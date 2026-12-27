class Kith < Formula
  desc "Local coordination daemon and CLI for parallel coding agents"
  homepage "https://github.com/connorhriley/kith"
  version "0.5.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/connorhriley/kith/releases/download/v0.5.1/kith-darwin-arm64", using: :nounzip
      sha256 "db071276a1b65578173317646740bfb16e152b25b17bcfc4e7887c315de3cd80"
    else
      url "https://github.com/connorhriley/kith/releases/download/v0.5.1/kith-darwin-amd64", using: :nounzip
      sha256 "2930b2fa2ac4f530389c6a2474399f78b5f1c918b92113b2253e48cfaadb885d"
    end

    resource "menubar" do
      url "https://github.com/connorhriley/kith/releases/download/v0.5.1/kith-menubar", using: :nounzip
      sha256 "84e22c920444f64f6e16da16aff65da44dbc0b35da83c674e71d6a7e2afab194"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/connorhriley/kith/releases/download/v0.5.1/kith-linux-arm64", using: :nounzip
      sha256 "871c9b8bbba2a4a505ce27caf468e16344786697d8ebdc2f45b13c75770b2b7f"
    else
      url "https://github.com/connorhriley/kith/releases/download/v0.5.1/kith-linux-amd64", using: :nounzip
      sha256 "c41a00205cc38c26c0cc54922773203e4a7f39f06f23d8fbac8cb5899f8abc8e"
    end
  end

  def install
    binary = Dir["kith-*"].first || "kith"
    bin.install binary => "kith"
    if OS.mac?
      resource("menubar").stage do
        bin.install "kith-menubar"
      end
    end
  end

  def caveats
    <<~EOS
      Run `kith install` to wire up detected MCP clients, hooks, the local daemon, and the macOS menu bar app.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/kith version")
  end
end
