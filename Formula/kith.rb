class Kith < Formula
  desc "Local coordination daemon and CLI for parallel coding agents"
  homepage "https://github.com/connorhriley/kith"
  version "0.6.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/connorhriley/kith/releases/download/v0.6.0/kith-darwin-arm64", using: :nounzip
      sha256 "1f263576406fdb01857c768ce8b48fdb3597975aac9d1ece1a5b1a096de9053f"
      resource "fleet" do
        url "https://github.com/connorhriley/kith/releases/download/v0.6.0/kith-fleet-darwin-arm64", using: :nounzip
        sha256 "7ce544885e3ea9a28ca0238fc0efb2595e40c5cc45581972ffcb4145991b0017"
      end
    else
      url "https://github.com/connorhriley/kith/releases/download/v0.6.0/kith-darwin-amd64", using: :nounzip
      sha256 "de6e45432d0da7a728be002fd34f7abd097f5030c452db2d22891deb6409f17f"
      resource "fleet" do
        url "https://github.com/connorhriley/kith/releases/download/v0.6.0/kith-fleet-darwin-amd64", using: :nounzip
        sha256 "98c31b4e8a0e559108f79caec57550286277336034fafe7bee20d1d523b77c2f"
      end
    end

    resource "menubar" do
      url "https://github.com/connorhriley/kith/releases/download/v0.6.0/kith-menubar", using: :nounzip
      sha256 "697d2a22be8e62ca4fb1ca7dec16f74fb638f2e0da46ba0eedcf768726359cf1"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/connorhriley/kith/releases/download/v0.6.0/kith-linux-arm64", using: :nounzip
      sha256 "5f60aa9fda9e0c612c2b533ca8fae193f7d10b2372d2392cb939c2c11fd52dfe"
      resource "fleet" do
        url "https://github.com/connorhriley/kith/releases/download/v0.6.0/kith-fleet-linux-arm64", using: :nounzip
        sha256 "211873e9b8a94631d0b54e77bc38622d5488c4e7e751e935e4658c610606355f"
      end
    else
      url "https://github.com/connorhriley/kith/releases/download/v0.6.0/kith-linux-amd64", using: :nounzip
      sha256 "0a9172de56000f9baf0122e2c67531938f9469260d6ff6bfe91d76c77be5b2aa"
      resource "fleet" do
        url "https://github.com/connorhriley/kith/releases/download/v0.6.0/kith-fleet-linux-amd64", using: :nounzip
        sha256 "d15f6069bd95b9ced07a53949c285a6e20c89e1cccc5b9c0790188b108361c81"
      end
    end
  end

  def install
    binary = Dir["kith-*"].first || "kith"
    bin.install binary => "kith"
    resource("fleet").stage do
      fleet_bin = Dir["kith-fleet-*"].first || "kith-fleet"
      bin.install fleet_bin => "kith-fleet"
    end
    if OS.mac?
      resource("menubar").stage do
        bin.install "kith-menubar"
      end
    end
  end

  def caveats
    <<~EOS
      Run `kith install` to wire up detected MCP clients, hooks, the local daemon, and the macOS menu bar app.
      Run `kith fleet` to see every coding agent on your machine.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/kith version")
  end
end
