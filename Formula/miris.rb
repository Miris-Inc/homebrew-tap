# frozen_string_literal: true

# Miris CLI Formula
class Miris < Formula
  desc "Command-line client for the Miris 3D streaming platform"
  homepage "https://www.miris.com"
  # UTC time the tap first saw prd serve this miris commit; the URLs pin that commit's miris-cli release.
  version "2026.10.14.2349"

  on_macos do
    on_arm do
      url "https://github.com/Miris-Inc/miris-cli/releases/download/ea2e006/miris_darwin_arm64.zip"
      sha256 "a606a2319aa4aeed5012da092541d6f4b33cc043148879d74607076d8a7ac993"
    end

    on_intel do
      url "https://github.com/Miris-Inc/miris-cli/releases/download/ea2e006/miris_darwin_amd64.zip"
      sha256 "cb93abf106d1e5c2f76c1d2f3cb82efefb44aec7362b8b957ae1061cfdc0730f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Miris-Inc/miris-cli/releases/download/ea2e006/miris_linux_arm64.tar.gz"
      sha256 "fc6fe2e216a88d763a108f291a5499b83306988ebc5305b48081ed89726545fb"
    end

    on_intel do
      url "https://github.com/Miris-Inc/miris-cli/releases/download/ea2e006/miris_linux_amd64.tar.gz"
      sha256 "a9f40d92a5abf7eb45cd7994fbee48cbf4c01a834e038b32dfc9f792c0aabc29"
    end
  end

  def install
    bin.install "miris"
  end

  test do
    assert_match "miris version", shell_output("#{bin}/miris --version")
  end
end
