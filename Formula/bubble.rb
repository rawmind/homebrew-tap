class Bubble < Formula
  desc "Sandbox on macOS for working with coding agents (Lima VM + gVisor)"
  homepage "https://github.com/rawmind/bubble"
  url "https://github.com/rawmind/bubble/archive/refs/tags/v0.5.2.tar.gz"
  sha256 "779afbd88c201d7c149f08c65f327dbd554815b7b4a2da8fcb4eb25d82236fe0"
  license :cannot_represent
  head "https://github.com/rawmind/bubble.git", branch: "master"

  depends_on "go" => :build
  depends_on "lima"
  depends_on :macos

  def install
    ldflags = %W[
      -X bubble/internal/version.version=#{version}
      -X bubble/internal/version.commit=8a1fcbf50457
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
