class Bubble < Formula
  desc "Sandbox on macOS for working with coding agents (Lima VM + gVisor)"
  homepage "https://github.com/rawmind/bubble"
  url "https://github.com/rawmind/bubble/archive/refs/tags/v0.4.0.tar.gz"
  sha256 "a8444278a440916ca381118624eb2fae0f99f39c7e11dfc78424dd20f903359b"
  license :cannot_represent
  head "https://github.com/rawmind/bubble.git", branch: "master"

  depends_on "go" => :build
  depends_on "lima"
  depends_on :macos

  def install
    ldflags = %W[
      -X bubble/internal/version.version=#{version}
      -X bubble/internal/version.commit=8641e7c44fc9
      -X bubble/internal/version.date=#{time.iso8601}
    ]
    system "go", "build", *std_go_args(ldflags:), "./cmd/bubble"

    generate_completions_from_executable(bin/"bubble", "completion")
  end

  def caveats
    <<~EOS
      Start a sandbox in your project folder:
        bubble shell --preset claude-code
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bubble --version")
  end
end
