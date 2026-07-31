class KalshiAgentCli < Formula
  desc "Agent-native CLI for the Kalshi API"
  homepage "https://github.com/bobashopcashier/kalshi-agent-cli"
  url "https://github.com/bobashopcashier/kalshi-agent-cli/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "a88b6307822b6b6a4e19171c11c1d3a8bef3fd47f91967297b37e4f238d05d93"
  head "https://github.com/bobashopcashier/kalshi-agent-cli.git", branch: "main"

  depends_on "go" => :build

  def install
    system "go", "build", *std_go_args(output: bin/"kalshi", ldflags: "-X main.version=#{version}"), "./cmd/kalshi"
  end

  test do
    assert_match %Q("version":"#{version}"), shell_output("#{bin}/kalshi --version")
    assert_match '"command":"commands.list"', shell_output("#{bin}/kalshi commands list --compact")
  end
end
