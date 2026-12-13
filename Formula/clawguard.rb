class Clawguard < Formula
  desc "Zero-dependency security scanner for AI agent infrastructure"
  homepage "https://apatheticmioz.github.io/clawguard/"
  url "https://github.com/ApatheticMioz/clawguard/releases/download/v0.8.0/apatheticmioz-clawguard-0.8.0.tgz"
  sha256 "efb61235b35833f2905a5695952adaf1145f0042ce17816c15f17735ce5a1b6b"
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
