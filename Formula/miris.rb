# frozen_string_literal: true

# Miris CLI Formula
class Miris < Formula
  desc "Command-line client for the Miris 3D streaming platform"
  homepage "https://www.miris.com"
  # UTC time the tap first saw prd serve this miris commit; the URLs pin that commit's miris-cli release.
  version "2026.11.25.2123"

  on_macos do
    on_arm do
      url "https://github.com/Miris-Inc/miris-cli/releases/download/f7924fa/miris_darwin_arm64.zip"
      sha256 "164d4fa776018e0bb002ae314746f444ea7a26e070c634d0912af9e6b6fed970"
    end

    on_intel do
      url "https://github.com/Miris-Inc/miris-cli/releases/download/f7924fa/miris_darwin_amd64.zip"
      sha256 "3e63599b88ca44a86bc9ad79d6c8c30e11eeca7c5afb8f90af2313b4e9fdd9b7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Miris-Inc/miris-cli/releases/download/f7924fa/miris_linux_arm64.tar.gz"
      sha256 "ec2ee3acf06f05661c3666f22dc6ce3f9afda32435d1d5ab327c1066fd5dcb0e"
    end

    on_intel do
      url "https://github.com/Miris-Inc/miris-cli/releases/download/f7924fa/miris_linux_amd64.tar.gz"
      sha256 "238b055bc7eb6e1f2c467a97be776c50a9f60a6694fb2a5417508602e9a3f3f8"
    end
  end

  def install
    bin.install "miris"
  end

  test do
    assert_match "miris version", shell_output("#{bin}/miris --version")
  end
end
