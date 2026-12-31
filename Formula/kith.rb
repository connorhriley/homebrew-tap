class Kith < Formula
  desc "Local coordination daemon and CLI for parallel coding agents"
  homepage "https://github.com/connorhriley/kith"
  version "0.5.3"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/connorhriley/kith/releases/download/v0.5.3/kith-darwin-arm64", using: :nounzip
      sha256 "cafb2c67fec89df6a421f420733400e1ca5b77701f2597c1ae8b77de14e2f91b"
    else
      url "https://github.com/connorhriley/kith/releases/download/v0.5.3/kith-darwin-amd64", using: :nounzip
      sha256 "7ae4f90aae8326f8527b2aca6e3156019c7f8ac1112230713f32ae5e7b2c87e7"
    end

    resource "menubar" do
      url "https://github.com/connorhriley/kith/releases/download/v0.5.3/kith-menubar", using: :nounzip
      sha256 "905727e2e4b536e1562e3a2ca85f1d7e4ec91eee8dfb00654d54b28b3b2f5659"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/connorhriley/kith/releases/download/v0.5.3/kith-linux-arm64", using: :nounzip
      sha256 "63ea3db536ea998a226c79fb034b54246cecc9891e2ddf986c9e0aa4b7b7c3ad"
    else
      url "https://github.com/connorhriley/kith/releases/download/v0.5.3/kith-linux-amd64", using: :nounzip
      sha256 "561f75b67b6a97dcb41629e53e318c26dfe65b2d961c581082603bb8c657d687"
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
