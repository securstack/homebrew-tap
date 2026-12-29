class Securstack < Formula
  desc "Run repository security scans and Shielding workflows"
  homepage "https://securstack.io"
  version "0.5.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://downloads.securstack.io/cli/v0.5.0/securstack-darwin-arm64", using: :nounzip
      sha256 "d4bc6092059b073acdaeb82eb12424b589e37d1e8f6db535bb498b8bdc94efa9"
    else
      url "https://downloads.securstack.io/cli/v0.5.0/securstack-darwin-x64", using: :nounzip
      sha256 "f9f5edde6499ac78127545691bbde2c2db87fdab4dd4661325fae0cc89e8348c"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://downloads.securstack.io/cli/v0.5.0/securstack-linux-arm64", using: :nounzip
      sha256 "e2ceba8b9cd517ac4dd0ac7cf819128d8a762225d2f3eacb8cb57f41f3e88737"
    else
      url "https://downloads.securstack.io/cli/v0.5.0/securstack-linux-x64", using: :nounzip
      sha256 "3ebfd5d7ddcc3428ca545d9268ef979505be42faf8d2969076b0ab509c3690a4"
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
