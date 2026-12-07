# ExodeUI CLI. Tap: brew tap fridayowl/exode && brew trust fridayowl/exode && brew install exode
# Updated by cli/packaging/update-formula.mjs on each release.
class Exode < Formula
  desc "Create, preview, test and ship interactive motion on the ExodeUI engine"
  homepage "https://exodeui.com/cli"
  url "https://registry.npmjs.org/@exodeui/cli/-/cli-2.4.0.tgz"
  sha256 "d822bf0a8ac178c060dafb060e9c1518f6e61b243a08c7e4989a73d6e16d2e9c"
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
