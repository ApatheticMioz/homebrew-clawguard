class Clawguard < Formula
  desc "Zero-dependency security scanner for AI agent infrastructure"
  homepage "https://apatheticmioz.github.io/clawguard/"
  url "https://github.com/ApatheticMioz/clawguard/releases/download/v0.15.1/apatheticmioz-clawguard-0.15.1.tgz"
  sha256 "7dd45930ab22f2e255372b16e10f301fd71c6bf89dc57994445a4c7f006a4a59"
  license "MIT"
  head "https://github.com/ApatheticMioz/clawguard.git", branch: "main"

  def install
    libexec.install Dir["package/*"]
    bin.install_symlink libexec/"bin/clawguard.js" => "clawguard"
    bin.install_symlink libexec/"bin/clawguard-mcp.js" => "clawguard-mcp"
  end

  test do
    assert_match "clawguard", shell_output("#{bin}/clawguard --version")
  end
end
