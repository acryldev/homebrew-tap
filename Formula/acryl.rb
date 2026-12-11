class Acryl < Formula
  desc "Build agentic apps from plugins: ACRYL Control Center and its launcher"
  homepage "https://acryl.dev"
  url "https://registry.npmjs.org/acryl/-/acryl-0.4.0.tgz"
  sha256 "97a98ea2f7eb61c8e9e9eda1a9d8748e5031d0ada7bc59a1e3816df45124ca35"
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
