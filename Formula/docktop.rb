require "json"

class Docktop < Formula
  desc "Terminal dashboard for Docker and runC containers"
  homepage "https://github.com/M1XZG/docktop"
  url "https://github.com/M1XZG/docktop/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "5e31379b6b44a1e1751a919309d9ce9d399b7e9614a13a07541069bf5f097d99"
  license "0BSD"

  depends_on "go" => :build

  livecheck do
    url :stable
    strategy :github_latest
  end

  deny_network_access!

  def fetch
    system "go", "mod", "download"
  end

  def install
    ENV["CGO_ENABLED"] = "0"
    system "go", "build", *std_go_args(ldflags: "-X main.version=#{version}"), "./cmd/docktop"
  end

  test do
    assert_equal "docktop #{version}", shell_output("#{bin}/docktop --version").strip
    containers = JSON.parse(shell_output("#{bin}/docktop --demo --once"))
    assert_predicate containers, :any?
  end
end
