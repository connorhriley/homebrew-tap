class Kith < Formula
  desc "Local coordination daemon and CLI for parallel coding agents"
  homepage "https://github.com/connorhriley/kith"
  version "0.6.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/connorhriley/kith/releases/download/v0.6.1/kith-darwin-arm64", using: :nounzip
      sha256 "4121b173cf0f0c327f41805270ca7c8ada11a9ff1b362a2f6f8f70aa9801e5b1"
      resource "fleet" do
        url "https://github.com/connorhriley/kith/releases/download/v0.6.1/kith-fleet-darwin-arm64", using: :nounzip
        sha256 "217f7c6506bdbde9f02f5422dd785ae2eac78c029680222b2dc5eb7909f600fb"
      end
    else
      url "https://github.com/connorhriley/kith/releases/download/v0.6.1/kith-darwin-amd64", using: :nounzip
      sha256 "ac37513f59a5ebfe9ca0c1fcdb6fe3a6f42376c5a678555276380ce06439a226"
      resource "fleet" do
        url "https://github.com/connorhriley/kith/releases/download/v0.6.1/kith-fleet-darwin-amd64", using: :nounzip
        sha256 "86ad428e075c7c7256031cf91f32a86a39a4a2f7ab9f2535827ffce14c546f6c"
      end
    end

    resource "menubar" do
      url "https://github.com/connorhriley/kith/releases/download/v0.6.1/kith-menubar", using: :nounzip
      sha256 "697d2a22be8e62ca4fb1ca7dec16f74fb638f2e0da46ba0eedcf768726359cf1"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/connorhriley/kith/releases/download/v0.6.1/kith-linux-arm64", using: :nounzip
      sha256 "8f261cedc31cb6b608f379871c86092d4a14e9ff38368c5c07a33e141ac0d271"
      resource "fleet" do
        url "https://github.com/connorhriley/kith/releases/download/v0.6.1/kith-fleet-linux-arm64", using: :nounzip
        sha256 "9b9df9f7ad237e6a60d2e528b59b5584a9d946f1845fd8805a6346950fe25171"
      end
    else
      url "https://github.com/connorhriley/kith/releases/download/v0.6.1/kith-linux-amd64", using: :nounzip
      sha256 "102c1c66da150ab535c76a421bd1245b7be70c5a638fe32b47704efc99372c3d"
      resource "fleet" do
        url "https://github.com/connorhriley/kith/releases/download/v0.6.1/kith-fleet-linux-amd64", using: :nounzip
        sha256 "92c2aa428d83e0d2e3b98fc680e374f479450259aba0303bb780ac4e7a4f28e8"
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
