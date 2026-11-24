# frozen_string_literal: true

# Miris CLI Formula
class Miris < Formula
  desc "Command-line client for the Miris 3D streaming platform"
  homepage "https://www.miris.com"
  # UTC time the tap first saw prd serve this miris commit; the URLs pin that commit's miris-cli release.
  version "2026.11.24.1723"

  on_macos do
    on_arm do
      url "https://github.com/Miris-Inc/miris-cli/releases/download/c57dc61/miris_darwin_arm64.zip"
      sha256 "887fe6dd16c2afc32ddf0e6c6b1e711ad511ec7549c7f1a82cc18287dd9dab50"
    end

    on_intel do
      url "https://github.com/Miris-Inc/miris-cli/releases/download/c57dc61/miris_darwin_amd64.zip"
      sha256 "1b9066f62a4df4036653d3d0f88933e954348b4c258aa5c84176a9e22861fcc6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Miris-Inc/miris-cli/releases/download/c57dc61/miris_linux_arm64.tar.gz"
      sha256 "36fce9bb00fad01176feff6451e25fa1048a732961e500c57dd277af717d10ae"
    end

    on_intel do
      url "https://github.com/Miris-Inc/miris-cli/releases/download/c57dc61/miris_linux_amd64.tar.gz"
      sha256 "f591bad370ce89059f3fbae5536782a6146c34c2f92f2af1223a28ad9fd961aa"
    end
  end

  def install
    bin.install "miris"
  end

  test do
    assert_match "miris version", shell_output("#{bin}/miris --version")
  end
end
