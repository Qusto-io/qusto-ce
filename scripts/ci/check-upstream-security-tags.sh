#!/usr/bin/env bash
# Report upstream release tags that look security-relevant and whose fix commits
# are not evidenced in this repo. Read-only: never modifies code or refs beyond
# reading. Always exits 0 for "findings" (fail soft); the caller decides what to
# do with the report.
#
# Inputs (env):
#   UPSTREAM_TAG_REF   ref namespace holding upstream tags   (default refs/upstream-tags)
#   FLOOR_TAG          last tag known to be fully integrated (default: read from
#                      "floor_tag:" in docs/UPSTREAM_INTEGRATION_STATE.md, else v3.2.0);
#                      only stable tags newer than this are examined
#   INTEGRATED_REF     integrated_upstream_tip commit        (default: read from
#                      docs/UPSTREAM_INTEGRATION_STATE.md)
#   MAIN_REF           ref to test integration against       (default HEAD)
#   GH_REPO_UPSTREAM   owner/repo for release notes          (default plausible/analytics)
#   SKIP_RELEASE_NOTES set to 1 to skip the GitHub API lookup
#   ACK_FILE           reviewed-and-not-applicable commits   (default .github/upstream-security-acks.txt;
#                      lines "<sha-prefix> reason", # comments ok)
#   REPORT_FILE        markdown report path                  (default ./security-tags-report.md)
#   GITHUB_OUTPUT      if set, receives unintegrated_count, unintegrated_tags
#
# Evidence that a fix commit is integrated, strongest first:
#   ancestor   - commit is an ancestor of MAIN_REF
#   cherry-x   - a MAIN_REF commit message has "cherry picked from commit <sha>"
#   patch-id   - git cherry finds an equivalent patch in MAIN_REF or the tip history
#   ack        - listed in ACK_FILE (human-reviewed, not applicable to Qusto)
#   subject    - same subject (ignoring a trailing "(#123)") exists in tip history
#                or MAIN_REF history (weakest; the commit may have been adapted)
set -uo pipefail

TAG_REF="${UPSTREAM_TAG_REF:-refs/upstream-tags}"
FLOOR="${FLOOR_TAG:-}"
if [ -z "${FLOOR}" ] && [ -f docs/UPSTREAM_INTEGRATION_STATE.md ]; then
  FLOOR="$(sed -n 's/^floor_tag: //p' docs/UPSTREAM_INTEGRATION_STATE.md | head -1)"
fi
FLOOR="${FLOOR:-v3.2.0}"
MAIN_REF="${MAIN_REF:-HEAD}"
REPO_UP="${GH_REPO_UPSTREAM:-plausible/analytics}"
REPORT="${REPORT_FILE:-security-tags-report.md}"
ACK_FILE="${ACK_FILE:-.github/upstream-security-acks.txt}"
SEC_RE='security|CVE-[0-9]|GHSA|vulnerab|disclos'

tip="${INTEGRATED_REF:-}"
if [ -z "${tip}" ] && [ -f docs/UPSTREAM_INTEGRATION_STATE.md ]; then
  tip="$(sed -n 's/^integrated_upstream_tip: //p' docs/UPSTREAM_INTEGRATION_STATE.md | head -1)"
fi
if [ -z "${tip}" ] || ! git cat-file -e "${tip}^{commit}" 2>/dev/null; then
  echo "::warning title=Security tag check skipped::integrated_upstream_tip unreadable"
  echo "unintegrated_count=0" >> "${GITHUB_OUTPUT:-/dev/null}"
  exit 0
fi

# Stable tags strictly newer than FLOOR, version-sorted.
mapfile -t tags < <(git for-each-ref --format='%(refname:strip=2)' "${TAG_REF}" \
  | grep -E '^v[0-9]+\.[0-9]+\.[0-9]+$' | sort -V \
  | awk -v f="${FLOOR}" 'found{print} $0==f{found=1}')

# Subjects (PR suffix stripped) already present in tip history or main.
subjects="$(mktemp)"
git log --format='%s' "${tip}" "${MAIN_REF}" | sed -E 's/ \(#[0-9]+\)$//' | sort -u > "${subjects}"

unint_tags=()
{
  echo "Upstream release tags newer than \`${FLOOR}\`, checked against \`${MAIN_REF}\` and tip \`${tip:0:10}\`."
  echo
} > "${REPORT}"

prev="${FLOOR}"
for tag in "${tags[@]}"; do
  ref="${TAG_REF}/${tag}"
  range="${TAG_REF}/${prev}..${ref}"
  git rev-parse -q --verify "${TAG_REF}/${prev}" >/dev/null || range="${ref}"
  prev="${tag}"

  # Security relevance: release notes OR added CHANGELOG lines.
  why=""
  if [ "${SKIP_RELEASE_NOTES:-0}" != 1 ]; then
    notes="$(gh api "repos/${REPO_UP}/releases/tags/${tag}" --jq .body 2>/dev/null || true)"
    printf '%s' "${notes}" | grep -qiE "${SEC_RE}" && why="release notes"
  fi
  if [ -z "${why}" ]; then
    git diff "${range/../...}" -- CHANGELOG.md 2>/dev/null | grep -E '^\+[^+]' | grep -qiE "${SEC_RE}" \
      && why="CHANGELOG diff"
  fi
  [ -z "${why}" ] && { echo "- \`${tag}\`: not security-flagged" >> "${REPORT}"; continue; }

  rows="" missing=0
  while read -r c; do
    [ -z "${c}" ] && continue
    # Skip commits that only touch CHANGELOG.md.
    [ -z "$(git show --format= --name-only "${c}" | grep -v '^CHANGELOG.md$' | grep -v '^$')" ] && continue
    subj="$(git log -1 --format=%s "${c}")"
    ev=""
    if git merge-base --is-ancestor "${c}" "${MAIN_REF}" 2>/dev/null; then ev=ancestor
    elif git log "${MAIN_REF}" -F --grep="cherry picked from commit ${c}" --format=%h | grep -q .; then ev=cherry-x
    elif git cherry "${MAIN_REF}" "${c}" "${c}^" 2>/dev/null | grep -q '^-' \
      || git cherry "${tip}" "${c}" "${c}^" 2>/dev/null | grep -q '^-'; then ev=patch-id
    elif [ -f "${ACK_FILE}" ] && grep -E '^[0-9a-f]{7,40}( |$)' "${ACK_FILE}" | awk '{print $1}' \
      | while read -r a; do case "${c}" in "${a}"*) exit 1;; esac; done; [ $? -eq 1 ]; then ev=ack
    elif grep -qxF -- "$(printf '%s' "${subj}" | sed -E 's/ \(#[0-9]+\)$//')" "${subjects}"; then ev=subject
    fi
    [ -z "${ev}" ] && { ev="NOT FOUND"; missing=$((missing+1)); }
    rows+="  - \`${c:0:10}\` ${subj} - **${ev}**"$'\n'
  done < <(git rev-list --no-merges --reverse "${range}")

  verdict="integrated"
  if [ "${missing}" -gt 0 ]; then verdict="UNINTEGRATED"; unint_tags+=("${tag}"); fi
  { echo "- \`${tag}\` security-flagged via ${why}: **${verdict}**"; printf '%s' "${rows}"; } >> "${REPORT}"
done

cat "${REPORT}"
{
  echo "unintegrated_count=${#unint_tags[@]}"
  echo "unintegrated_tags=${unint_tags[*]:-}"
} >> "${GITHUB_OUTPUT:-/dev/null}"
exit 0
