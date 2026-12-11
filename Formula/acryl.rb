class Acryl < Formula
  desc "Build agentic apps from plugins: ACRYL Control Center and its launcher"
  homepage "https://acryl.dev"
  url "https://registry.npmjs.org/acryl/-/acryl-0.4.1.tgz"
  sha256 "87ec19670ce89916ef2c4076775e6e970b548f7d4b53623ca6d2df62998f196e"
  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/acryl --version")
    assert_match "ACRYL Control Center", shell_output("#{bin}/acryl --help")
  end
end
