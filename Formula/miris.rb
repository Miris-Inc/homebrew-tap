# frozen_string_literal: true

# Miris CLI Formula
class Miris < Formula
  desc "Command-line client for the Miris 3D streaming platform"
  homepage "https://www.miris.com"
  # UTC time the tap first saw prd serve this miris commit; the URLs pin that commit's miris-cli release.
  version "2026.10.16.2227"

  on_macos do
    on_arm do
      url "https://github.com/Miris-Inc/miris-cli/releases/download/adc8953/miris_darwin_arm64.zip"
      sha256 "9b559d8ec90e8a4d621b9a97d51ed271f8085540fa8a0b9abe7068a73904df80"
    end

    on_intel do
      url "https://github.com/Miris-Inc/miris-cli/releases/download/adc8953/miris_darwin_amd64.zip"
      sha256 "bbd00e00785e520716cb7258e7a221179a5f711bbb3c30c0722b4b5e8ff24c4d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Miris-Inc/miris-cli/releases/download/adc8953/miris_linux_arm64.tar.gz"
      sha256 "972901bd071064b853f01af49aea0d997e93a823155700684ad18c966c8adc55"
    end

    on_intel do
      url "https://github.com/Miris-Inc/miris-cli/releases/download/adc8953/miris_linux_amd64.tar.gz"
      sha256 "2f72dba7a7868dab4b61d210a0c27ce3761eba5afafaa0f198a073480a21eb89"
    end
  end

  def install
    bin.install "miris"
  end

  test do
    assert_match "miris version", shell_output("#{bin}/miris --version")
  end
end
