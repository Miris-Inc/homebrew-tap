# frozen_string_literal: true

# Miris CLI Formula
class Miris < Formula
  desc "Command-line client for the Miris 3D streaming platform"
  homepage "https://www.miris.com"
  # UTC time the tap first saw prd serve this miris commit; the URLs pin that commit's miris-cli release.
  version "2026.12.23.1950"

  on_macos do
    on_arm do
      url "https://github.com/Miris-Inc/miris-cli/releases/download/136caf6/miris_darwin_arm64.zip"
      sha256 "a28ac5cda6f187e8b2d6bd4d698ab81285f6a4e8ee279a854b26976492877964"
    end

    on_intel do
      url "https://github.com/Miris-Inc/miris-cli/releases/download/136caf6/miris_darwin_amd64.zip"
      sha256 "647cc76ad7bfd4c6b91c4870244466eb7f0811a03bb4e909551a4d79e5f3230f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Miris-Inc/miris-cli/releases/download/136caf6/miris_linux_arm64.tar.gz"
      sha256 "d3bc77f2cb58ea20a5f138229e568e27d3141cbe3e528e45a0bddec8183e1177"
    end

    on_intel do
      url "https://github.com/Miris-Inc/miris-cli/releases/download/136caf6/miris_linux_amd64.tar.gz"
      sha256 "b1027f84548a09107cc9f195abbe5b006cff97d0a39f2207952d2df33c892c11"
    end
  end

  def install
    bin.install "miris"
  end

  test do
    assert_match "miris version", shell_output("#{bin}/miris --version")
  end
end
