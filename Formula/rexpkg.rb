# Written by the Release workflow of https://github.com/bedirhangull/rexpkg.
# Edits here are replaced by the next release.
class Rexpkg < Formula
  desc "Install Rex plugins from the community plugin registry"
  homepage "https://github.com/bedirhangull/rexpkg"
  url "https://github.com/bedirhangull/rexpkg/archive/refs/tags/v0.2.0.tar.gz"
  sha256 "591fc121605d3bd45f33bbd51a8eaf72bc609a19846d12848315434f29b716dc"
  license "MIT"
  head "https://github.com/bedirhangull/rexpkg.git", branch: "main"

  depends_on "go" => :build

  def install
    system "go", "build", *std_go_args(ldflags: "-X main.version=#{version}")
  end

  test do
    assert_match "rexpkg #{version}", shell_output("#{bin}/rexpkg version")
    assert_match "rexpkg installs Rex plugins", shell_output("#{bin}/rexpkg help")
  end
end
