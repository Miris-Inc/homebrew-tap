# frozen_string_literal: true

# Miris CLI Formula
class Miris < Formula
  desc "Command-line client for the Miris 3D streaming platform"
  homepage "https://www.miris.com"
  # UTC time the tap first saw prd serve this miris commit; the URLs pin that commit's miris-cli release.
  version "2026.12.18.2321"

  on_macos do
    on_arm do
      url "https://github.com/Miris-Inc/miris-cli/releases/download/3d27acd/miris_darwin_arm64.zip"
      sha256 "fabaf03b3ee03c3e33175c91fbdf210a428fac01c87bee3892a6441b7723c352"
    end

    on_intel do
      url "https://github.com/Miris-Inc/miris-cli/releases/download/3d27acd/miris_darwin_amd64.zip"
      sha256 "e843b029cf8b99162a761ab1c2e61e7811f3fc8bba4361bdc22f63ed343108ec"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Miris-Inc/miris-cli/releases/download/3d27acd/miris_linux_arm64.tar.gz"
      sha256 "f75ab19a58ad0be42cff3bcab919129849148ec36b2806f177e92b0de4bf30a4"
    end

    on_intel do
      url "https://github.com/Miris-Inc/miris-cli/releases/download/3d27acd/miris_linux_amd64.tar.gz"
      sha256 "db6d7cd200fbd902257737b025a57d94c9fe69ad2982e30836f115928c951a23"
    end
  end

  def install
    bin.install "miris"
  end

  test do
    assert_match "miris version", shell_output("#{bin}/miris --version")
  end
end
