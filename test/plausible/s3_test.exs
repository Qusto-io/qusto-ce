defmodule Plausible.S3Test do
  use ExUnit.Case, async: true
  doctest Plausible.S3, import: true

  describe "import_presign_upload/2" do
    # the name comes from the uploading browser
    for {label, filename, key} <- [
          {"parent directories", "../../other-bucket/data.csv", ".._.._other-bucket_data.csv"},
          {"another site's folder", "x/../../456/data.csv", "x_.._.._456_data.csv"},
          {"a query string", "data.csv?acl", "data.csv_acl"},
          {"a bare parent directory", "..", "__"}
        ] do
      test "keeps a name with #{label} inside the site's folder" do
        upload = Plausible.S3.import_presign_upload(123, unquote(filename))
        url = URI.parse(upload.presigned_url)

        assert url.path == "/test-imports/123/" <> unquote(key)
        assert String.starts_with?(url.query, "X-Amz-Algorithm=")
        assert String.ends_with?(upload.s3_url, url.path)
      end
    end
  end
end
