class Glyphstorm < Formula
  desc "Generative ANSI/ASCII art for idle terminal windows"
  homepage "https://github.com/daanklijn/glyphstorm"
  url "https://github.com/daanklijn/glyphstorm/archive/refs/tags/v0.2.0.tar.gz"
  sha256 "6c295df7141b0f551f0182c5c2f1641ba6afcca151ff144a8ae65d90b8e23c69"
  license "MIT"
  head "https://github.com/daanklijn/glyphstorm.git", branch: "main"

  depends_on "go" => :build

  def install
    system "go", "build", *std_go_args(ldflags: "-s -w")
  end

  test do
    assert_match "glyphstorm", shell_output("#{bin}/glyphstorm --version")
    assert_match "plasma", shell_output("#{bin}/glyphstorm list")
  end
end
