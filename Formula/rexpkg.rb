# Written by the Release workflow of https://github.com/bedirhangull/rexpkg.
# Edits here are replaced by the next release.
class Rexpkg < Formula
  desc "Install Rex plugins from the community plugin registry"
  homepage "https://github.com/bedirhangull/rexpkg"
  url "https://github.com/bedirhangull/rexpkg/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "78ff17d4a3e476f7c3cb303f3617daf070d1bb23640ba9e7bf170a331d51edf3"
  license "MIT"
  head "https://github.com/bedirhangull/rexpkg.git", branch: "main"

  depends_on "go" => :build

  def install
    system "go", "build", *std_go_args(ldflags: "-s -w -X main.version=#{version}")
  end

  test do
    assert_match "rexpkg #{version}", shell_output("#{bin}/rexpkg version")
    assert_match "rexpkg installs Rex plugins", shell_output("#{bin}/rexpkg help")
  end
end
