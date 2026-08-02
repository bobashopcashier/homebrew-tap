class KalshiCli < Formula
  desc "Agent CLI for Kalshi with versioned, schema-validated JSON"
  homepage "https://github.com/bobashopcashier/kalshi-cli"
  url "https://github.com/bobashopcashier/kalshi-cli/archive/refs/tags/v0.4.1.tar.gz"
  sha256 "f1d4db6c5b59b408ad544854b01c9aa268ece9260ebf1ffde1e559b89e602938"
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
