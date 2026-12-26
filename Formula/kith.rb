class Kith < Formula
  desc "Local coordination daemon and CLI for parallel coding agents"
  homepage "https://github.com/connorhriley/kith"
  version "0.5.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/connorhriley/kith/releases/download/v#{version}/kith-darwin-arm64", using: :nounzip
      sha256 "110dc993ed3276ed03558562a3b84cdef6335c05c9317933d8c0cb5b2b21bacd"
    else
      url "https://github.com/connorhriley/kith/releases/download/v#{version}/kith-darwin-amd64", using: :nounzip
      sha256 "11425700ae1c5999f0e48b35ce8363bc30456a624da870ff3820864ae1bcf2b9"
    end

    resource "menubar" do
      url "https://github.com/connorhriley/kith/releases/download/v0.5.0/kith-menubar", using: :nounzip
      sha256 "8461c430bba05c076e08ccbede1262d9b735765b002a4b12fb7547720d72f809"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/connorhriley/kith/releases/download/v#{version}/kith-linux-arm64", using: :nounzip
      sha256 "b5c9a86006dda213e7e117bbc0b548c1e8a9169244c7becc93297a4643aaea51"
    else
      url "https://github.com/connorhriley/kith/releases/download/v#{version}/kith-linux-amd64", using: :nounzip
      sha256 "6db1d7b30bdc41d33aa46aaebd234c3d7744cb85fd3a352d06b83503dd604281"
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
      Run the following to configure detected MCP clients, hooks, and the macOS menu bar:
        kith install
        kith doctor

      Or inspect any Git repository read-only without installing hooks:
        kith audit
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/kith version")
  end
end
