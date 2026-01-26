# frozen_string_literal: true

# Example formula for a Go CLI tool distributed via GitHub releases.
# Copy this file and replace:
#   - URLs with your actual GitHub release URLs
#   - SHA256 checksums with actual values (use `shasum -a 256 <file>`)
#   - Description, homepage, and other metadata
class Miris < Formula
  desc 'Miris CLI tool'
  homepage 'https://github.com/miris-inc/mirissdk'
  version '0.1.9'

  on_macos do
    on_arm do
      url "https://github.com/Miris-Inc/MirisSDK/releases/download/MirisTools%40v#{version}/darwin-arm64.zip"
      sha256 '2fb417ea3b82a36701dbf228ebe76bc7cd1f94346b98b0236346dd5f7f7051f2'
    end

    on_intel do
      url "https://github.com/Miris-Inc/MirisSDK/releases/download/MirisTools%40v#{version}/darwin-amd64.zip"
      sha256 '3003b3a081ce03b905e8d1f3a2edb4ec1984c0404f2340a2784d776e25795ced'
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Miris-Inc/MirisSDK/releases/download/MirisTools%40v#{version}/linux-arm64.zip"
      sha256 '6f6d204ce6c392d408d92a909e151f380570b519266ec5310e2a05ef1ecf66ce'
    end

    on_intel do
      url "https://github.com/Miris-Inc/MirisSDK/releases/download/MirisTools%40v#{version}/linux-amd64.zip"
      sha256 '3120013e3dc6a945d529fc18d370073b72c22ce3ffd976654dcdda3f25056112'
    end
  end

  conflicts_with 'miris'

  def install
    bin.install 'miris'
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/miris --version")
  end
end
