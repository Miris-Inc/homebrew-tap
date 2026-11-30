# frozen_string_literal: true

# Miris CLI Formula
class Miris < Formula
  desc "Command-line client for the Miris 3D streaming platform"
  homepage "https://www.miris.com"
  # UTC time the tap first saw prd serve this miris commit; the URLs pin that commit's miris-cli release.
  version "2026.11.30.2023"

  on_macos do
    on_arm do
      url "https://github.com/Miris-Inc/miris-cli/releases/download/aa542e7/miris_darwin_arm64.zip"
      sha256 "e02fd189d2c15c42150d43b741ba45986ff9ac159639b4b2a712b5a6d928909a"
    end

    on_intel do
      url "https://github.com/Miris-Inc/miris-cli/releases/download/aa542e7/miris_darwin_amd64.zip"
      sha256 "71985635b007fb48fd80c01e6b8d01ce1e9c1bf9ead3b5c85a22f4705fcd0880"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Miris-Inc/miris-cli/releases/download/aa542e7/miris_linux_arm64.tar.gz"
      sha256 "e3df03d7d4891542d577d7ecc60cb048d371c51dda186cb6e532fcf59f88b3a5"
    end

    on_intel do
      url "https://github.com/Miris-Inc/miris-cli/releases/download/aa542e7/miris_linux_amd64.tar.gz"
      sha256 "2f9e29562a5b128e8c72360ea981f985b5c81995a9e991bcac0f033ab442f03c"
    end
  end

  def install
    bin.install "miris"
  end

  test do
    assert_match "miris version", shell_output("#{bin}/miris --version")
  end
end
