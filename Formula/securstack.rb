class Securstack < Formula
  desc "Run repository security scans and Shielding workflows"
  homepage "https://securstack.io"
  version "0.4.2"

  on_macos do
    if Hardware::CPU.arm?
      url "https://downloads.securstack.io/cli/v0.4.2/securstack-darwin-arm64", using: :nounzip
      sha256 "f391d134b3dfb8c37c6ab43b4760d511140e0c22191c772a0894de6d4dd74109"
    else
      url "https://downloads.securstack.io/cli/v0.4.2/securstack-darwin-x64", using: :nounzip
      sha256 "f1e3555c9439826c5f886c0a61c096c4d097d0c0ef879b0c2c8d8edf0dcb3f39"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://downloads.securstack.io/cli/v0.4.2/securstack-linux-arm64", using: :nounzip
      sha256 "3b4db0db8ac335126152a74b3fbf9e31fc02adb2651fe5e18d9d703827254dd4"
    else
      url "https://downloads.securstack.io/cli/v0.4.2/securstack-linux-x64", using: :nounzip
      sha256 "dd4f42902bdd21bb6b1b466bcdde75f988b9f0eade3e21152dabf2327b828453"
    end
  end

  def install
    binary = Dir["securstack-*"].first
    bin.install binary => "securstack"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/securstack --version")
  end
end
