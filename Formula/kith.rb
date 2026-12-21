class Kith < Formula
  desc "Local coordination for running parallel coding agents at scale"
  homepage "https://github.com/connorhriley/kith"
  url "https://registry.npmjs.org/kith-coord/-/kith-coord-0.3.0.tgz"
  sha256 "67111f32cf6f2d1723432a6ffc6c9d746219cc195f64d67d22d89d2e1fc2d802"
  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  def caveats
    <<~EOS
      Run the following to configure detected MCP clients, hooks, and the macOS menu bar:
        kith install
        kith doctor

      Or inspect any Git repository read-only without installing hooks:
        kith audit
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/kith --version")
  end
end
