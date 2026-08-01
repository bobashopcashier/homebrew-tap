class KalshiCli < Formula
  desc "Agent-native CLI for the Kalshi API"
  homepage "https://github.com/bobashopcashier/kalshi-cli"
  url "https://github.com/bobashopcashier/kalshi-cli/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "50bb22cc916764444e52ff7dc1920f66b7e7fcb84b02292ed4883e64a8a7597e"
  head "https://github.com/bobashopcashier/kalshi-cli.git", branch: "main"

  depends_on "go" => :build

  def install
    system "go", "build", *std_go_args(output: bin/"kalshi", ldflags: "-X main.version=#{version}"), "./cmd/kalshi"
  end

  test do
    assert_match %Q("version":"#{version}"), shell_output("#{bin}/kalshi --version")
    assert_match '"command":"commands.list"', shell_output("#{bin}/kalshi commands list --compact")
  end
end
