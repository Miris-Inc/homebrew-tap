# frozen_string_literal: true

# Miris CLI Formula
class Miris < Formula
  desc "Command-line client for the Miris 3D streaming platform"
  homepage "https://www.miris.com"
  # UTC time the tap first saw prd serve this miris commit; the URLs pin that commit's miris-cli release.
  version "2026.12.09.2124"

  on_macos do
    on_arm do
      url "https://github.com/Miris-Inc/miris-cli/releases/download/e05891d/miris_darwin_arm64.zip"
      sha256 "e6cdbe222680822cc8291cdcc6109c71c91b4152348bddd097c5c5a8caa972a3"
    end

    on_intel do
      url "https://github.com/Miris-Inc/miris-cli/releases/download/e05891d/miris_darwin_amd64.zip"
      sha256 "cce6eeaa016a29e2b65c6e56187b341da26c78773b856213a62158c305dac5c9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Miris-Inc/miris-cli/releases/download/e05891d/miris_linux_arm64.tar.gz"
      sha256 "6b13e19de73ec2ab4864f5d9237977c8cb11edb62291b831b088d51d34ff64d2"
    end

    on_intel do
      url "https://github.com/Miris-Inc/miris-cli/releases/download/e05891d/miris_linux_amd64.tar.gz"
      sha256 "3ee50c65c259a3c866c3f7f5b37350b76d72b611993d7371cb2026cf1c235acd"
    end
  end

  def install
    bin.install "miris"
  end

  test do
    assert_match "miris version", shell_output("#{bin}/miris --version")
  end
end
