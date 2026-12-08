# frozen_string_literal: true

# Miris CLI Formula
class Miris < Formula
  desc "Command-line client for the Miris 3D streaming platform"
  homepage "https://www.miris.com"
  # UTC time the tap first saw prd serve this miris commit; the URLs pin that commit's miris-cli release.
  version "2026.12.08.1826"

  on_macos do
    on_arm do
      url "https://github.com/Miris-Inc/miris-cli/releases/download/b0df668/miris_darwin_arm64.zip"
      sha256 "8f46cd404dc27365fa212a5005042dd8d52c8f46ceef44fdb74738fd34138d79"
    end

    on_intel do
      url "https://github.com/Miris-Inc/miris-cli/releases/download/b0df668/miris_darwin_amd64.zip"
      sha256 "42381aedb0469c7c31cae991c2112e627a4f9dac2006e3e8533ed9213884dfa0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Miris-Inc/miris-cli/releases/download/b0df668/miris_linux_arm64.tar.gz"
      sha256 "5d1238855ffcdc66619e621cba3b4ee4ddf21689e68970b7ed16f088b219dc93"
    end

    on_intel do
      url "https://github.com/Miris-Inc/miris-cli/releases/download/b0df668/miris_linux_amd64.tar.gz"
      sha256 "0dc5e3c79fd25185c2a94bfcdddcb15bea051d0523811e40ab4586c12958056a"
    end
  end

  def install
    bin.install "miris"
  end

  test do
    assert_match "miris version", shell_output("#{bin}/miris --version")
  end
end
