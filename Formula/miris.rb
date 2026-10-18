# frozen_string_literal: true

# Miris CLI Formula
class Miris < Formula
  desc "Command-line client for the Miris 3D streaming platform"
  homepage "https://www.miris.com"
  # UTC time the tap first saw prd serve this miris commit; the URLs pin that commit's miris-cli release.
  version "2026.10.18.0105"

  on_macos do
    on_arm do
      url "https://github.com/Miris-Inc/miris-cli/releases/download/af529c6/miris_darwin_arm64.zip"
      sha256 "ebcde2a0c31951ca9117df897c3d83d94fa614788d84b17fb5eec221fccf00dd"
    end

    on_intel do
      url "https://github.com/Miris-Inc/miris-cli/releases/download/af529c6/miris_darwin_amd64.zip"
      sha256 "7cffc05154ef71c68c0231e1565a50f223b542d77a6c6aa0adaf8a89e5d8a383"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Miris-Inc/miris-cli/releases/download/af529c6/miris_linux_arm64.tar.gz"
      sha256 "5e12ae9feda8cd0501b804b5ae0aba07dbc310ec17e4f3ba3f8e56f5a9a99a6d"
    end

    on_intel do
      url "https://github.com/Miris-Inc/miris-cli/releases/download/af529c6/miris_linux_amd64.tar.gz"
      sha256 "25439ee2a9c724b40868ddcb9cff8b4eb31e24de939a6fecb7a4b2819f105143"
    end
  end

  def install
    bin.install "miris"
  end

  test do
    assert_match "miris version", shell_output("#{bin}/miris --version")
  end
end
