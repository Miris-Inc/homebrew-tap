# frozen_string_literal: true

# Miris CLI Formula
class Miris < Formula
  desc "Command-line client for the Miris 3D streaming platform"
  homepage "https://www.miris.com"
  # UTC time the tap first saw prd serve this miris commit; the URLs pin that commit's miris-cli release.
  version "2026.12.23.2023"

  on_macos do
    on_arm do
      url "https://github.com/Miris-Inc/miris-cli/releases/download/bdecac6/miris_darwin_arm64.zip"
      sha256 "8b351f0062be50b442121a7b6ee26b710d0c071d2f09c488481a018724d2b886"
    end

    on_intel do
      url "https://github.com/Miris-Inc/miris-cli/releases/download/bdecac6/miris_darwin_amd64.zip"
      sha256 "00ee9c5298f38f838103fa172443e25ab78a12a3a0e4d7558020b621fdbd7f6e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Miris-Inc/miris-cli/releases/download/bdecac6/miris_linux_arm64.tar.gz"
      sha256 "04bf41b9f4094cb4c8034eda2539a5f4b4920e3a1f6b8613848018e8c9fde5ac"
    end

    on_intel do
      url "https://github.com/Miris-Inc/miris-cli/releases/download/bdecac6/miris_linux_amd64.tar.gz"
      sha256 "df18deeabc5fb9426bf64a45d9483f210824533ce8c70294a33071cce4342561"
    end
  end

  def install
    bin.install "miris"
  end

  test do
    assert_match "miris version", shell_output("#{bin}/miris --version")
  end
end
