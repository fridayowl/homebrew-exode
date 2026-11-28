# ExodeUI CLI. Tap: brew tap fridayowl/exode && brew trust fridayowl/exode && brew install exode
# Updated by cli/packaging/update-formula.mjs on each release.
class Exode < Formula
  desc "Create, preview, test and ship interactive motion on the ExodeUI engine"
  homepage "https://exodeui.com/cli"
  url "https://registry.npmjs.org/@exodeui/cli/-/cli-2.2.0.tgz"
  sha256 "4770ee8e0538e0b3c122588952dfb79406f7945db0bdddcb394f7d10d150aa44"
  license :cannot_represent

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  def caveats
    <<~EOS
      Sign in with the same account as the editor (30-day free trial):
        exode login
      Check your setup (a headless browser is downloaded if you have no Chrome):
        exode doctor --install-browser
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/exode --version")
  end
end
