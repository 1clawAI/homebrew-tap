class Oneclaw < Formula
  desc "CLI for 1Claw — secrets management for AI agents"
  homepage "https://1claw.co"
  url "https://registry.npmjs.org/@1claw/cli/-/cli-0.63.5.tgz"
  sha256 "25be6d7cba754d5f48ba31a03e7b19c5aadc34dc20b054df9397b63cb75d0436"
  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink Dir["#{libexec}/bin/*"]
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/1claw --version")
  end
end
