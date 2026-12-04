# frozen_string_literal: true

# Miris CLI Formula
class Miris < Formula
  desc "Command-line client for the Miris 3D streaming platform"
  homepage "https://www.miris.com"
  # UTC time the tap first saw prd serve this miris commit; the URLs pin that commit's miris-cli release.
  version "2026.12.04.0229"

  on_macos do
    on_arm do
      url "https://github.com/Miris-Inc/miris-cli/releases/download/85dda48/miris_darwin_arm64.zip"
      sha256 "8c7646bf4e1e88a6a55a5a6afa4783010012e73bb6392494124aa672594396c8"
    end

    on_intel do
      url "https://github.com/Miris-Inc/miris-cli/releases/download/85dda48/miris_darwin_amd64.zip"
      sha256 "834921930c3534ee75ee93c00ba164039528b05b24fb4a29a62e5a8cb2f3e434"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Miris-Inc/miris-cli/releases/download/85dda48/miris_linux_arm64.tar.gz"
      sha256 "765e606c4b32ae840fd45c7fdbbb1297a1bfa92682a715d7e23bf9a7c31bc915"
    end

    on_intel do
      url "https://github.com/Miris-Inc/miris-cli/releases/download/85dda48/miris_linux_amd64.tar.gz"
      sha256 "2bec9ffa96553d9fc985a266f357c8f99bca7129cd134345a79c3c581382230d"
    end
  end

  def install
    bin.install "miris"
  end

  test do
    assert_match "miris version", shell_output("#{bin}/miris --version")
  end
end
