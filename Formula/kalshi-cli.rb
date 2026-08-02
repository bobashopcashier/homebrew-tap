class KalshiCli < Formula
  desc "Agent CLI for Kalshi with versioned, schema-validated JSON"
  homepage "https://github.com/bobashopcashier/kalshi-cli"
  url "https://github.com/bobashopcashier/kalshi-cli/archive/refs/tags/v0.4.0.tar.gz"
  sha256 "1562bf877f1a2dd7e206c85474d13c50e6f44f40b0f68b90ce21caf6cf908bb4"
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
