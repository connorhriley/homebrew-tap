class Kith < Formula
  desc "Local coordination daemon and CLI for parallel coding agents"
  homepage "https://github.com/connorhriley/kith"
  version "0.5.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/connorhriley/kith/releases/download/v0.5.2/kith-darwin-arm64", using: :nounzip
      sha256 "c28ae0ccacd065996a7445e67db5463c1e10fbafb82de86c8f6f7ae8fd092bf8"
    else
      url "https://github.com/connorhriley/kith/releases/download/v0.5.2/kith-darwin-amd64", using: :nounzip
      sha256 "b35a2834a8dbe5f37c1eae1138a364d687c7c2964a928c5a6d0b3c9f59c19fbc"
    end

    resource "menubar" do
      url "https://github.com/connorhriley/kith/releases/download/v0.5.2/kith-menubar", using: :nounzip
      sha256 "84e22c920444f64f6e16da16aff65da44dbc0b35da83c674e71d6a7e2afab194"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/connorhriley/kith/releases/download/v0.5.2/kith-linux-arm64", using: :nounzip
      sha256 "429d75e113eb42a33f7eb3f4cddd990ea699cce2ff8ebb7ba5e29df552a3c07b"
    else
      url "https://github.com/connorhriley/kith/releases/download/v0.5.2/kith-linux-amd64", using: :nounzip
      sha256 "538d9adb17eec05358768112f35886aeeb22f957292020485c1302288631f725"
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
