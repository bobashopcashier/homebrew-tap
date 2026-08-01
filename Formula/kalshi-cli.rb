class KalshiCli < Formula
  desc "Agent-native CLI for the Kalshi API"
  homepage "https://github.com/bobashopcashier/kalshi-cli"
  url "https://github.com/bobashopcashier/kalshi-cli/archive/refs/tags/v0.2.0.tar.gz"
  sha256 "0b529b71212a3b763bf0d151333439cdaeb0c78b6688d095640b44c796631629"
  head "https://github.com/bobashopcashier/kalshi-cli.git", branch: "main"

  depends_on "go" => :build

  def install
    system "go", "build", *std_go_args(output: bin/"kalshi", ldflags: "-X main.version=#{version}"), "./cmd/kalshi"
  end

  test do
    assert_match %Q("version":"#{version}"), shell_output("#{bin}/kalshi --version")
    assert_match '"command":"commands.list"', shell_output("#{bin}/kalshi commands list --compact")
    assert_match '"name":"series.list"', shell_output("#{bin}/kalshi commands describe series.list --compact")
  end
end
