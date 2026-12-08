class Securstack < Formula
  desc "Run repository security scans and Shielding workflows"
  homepage "https://securstack.io"
  version "0.3.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://downloads.securstack.io/cli/v0.3.0/securstack-darwin-arm64", using: :nounzip
      sha256 "f4740012b90a284ae05930476d655e1e45190d6c08a6dcbf5ec626d7d42c5f1c"
    else
      url "https://downloads.securstack.io/cli/v0.3.0/securstack-darwin-x64", using: :nounzip
      sha256 "092f7ddc893f18af1129fe19e3a4873e37001f14de0de7b68f3288bbd14ca539"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://downloads.securstack.io/cli/v0.3.0/securstack-linux-arm64", using: :nounzip
      sha256 "ba3e1fce5624c4854e2599d10b5529835ae23b22342df2964005b814485e37e0"
    else
      url "https://downloads.securstack.io/cli/v0.3.0/securstack-linux-x64", using: :nounzip
      sha256 "42a013ef064c0b2200b399359a109c9381545999176f0b7bff0ebfbaf3acebed"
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
