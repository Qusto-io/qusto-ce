defmodule Plausible.HelpLinksTest do
  @moduledoc """
  Every help address the application shows must lead to a page, and a section, in docs/help.
  """
  use ExUnit.Case, async: true

  @help_url ~r{github\.com/Qusto-io/qusto-ce/blob/main/docs/help/([A-Za-z0-9/_-]+\.md)(#[a-z0-9-]+)?}
  @help_slug ~r{(?:docs|slug)=(?:"|\{if ce\?\(\), do: ")([a-z0-9/_-]+(?:#[a-z0-9-]+)?)"}

  test "links to help pages resolve" do
    links =
      for file <- source_files(),
          [_, page | anchor] <- Regex.scan(@help_url, File.read!(file)) do
        {file, page, List.first(anchor)}
      end

    slugs =
      for file <- source_files(),
          [_, slug] <- Regex.scan(@help_slug, File.read!(file)) do
        case String.split(slug, "#") do
          [page] -> {file, page <> ".md", nil}
          [page, section] -> {file, page <> ".md", "#" <> section}
        end
      end

    assert length(links) > 50
    assert length(slugs) > 20

    broken =
      Enum.reject(links ++ slugs, fn {_file, page, anchor} ->
        path = Path.join("docs/help", page)
        File.regular?(path) and (anchor in [nil, ""] or anchor in anchors(path))
      end)

    assert broken == []
  end

  test "no link points at a documentation host that does not exist" do
    assert Enum.filter(source_files(), &(File.read!(&1) =~ "docs.qusto.io")) == []
  end

  defp source_files do
    Enum.flat_map(["lib", "assets/js"], &Path.wildcard(&1 <> "/**/*.{ex,heex,eex,ts,tsx,js}"))
  end

  # the anchors GitHub generates for markdown headings
  defp anchors(path) do
    for "#" <> _ = line <- path |> File.read!() |> String.split("\n") do
      text = line |> String.trim_leading("#") |> String.trim() |> String.downcase()
      "#" <> (text |> String.replace(~r/[^a-z0-9 _-]/, "") |> String.replace(" ", "-"))
    end
  end
end
