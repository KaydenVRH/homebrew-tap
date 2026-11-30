class YtTui < Formula
  desc "Search and watch YouTube in the terminal, with real video and sound in sync"
  homepage "https://github.com/KaydenVRH/yt-tui"
  url "https://github.com/KaydenVRH/yt-tui/archive/refs/tags/v0.2.0.tar.gz"
  sha256 "3c26501f3b44a756a8539340748d5529fcffef746df3f4d57218324fc8a601f7"
  license "Unlicense"
  head "https://github.com/KaydenVRH/yt-tui.git", branch: "main"

  depends_on "rust" => :build
  depends_on "ffmpeg"
  depends_on "mpv"
  depends_on "yt-dlp"

  def install
    system "cargo", "install", *std_cargo_args
  end

  def caveats
    <<~EOS
      Video needs a terminal that speaks the kitty graphics protocol (kitty,
      Ghostty); elsewhere yt-tui plays audio only. Inside tmux:
        set -g allow-passthrough on
    EOS
  end

  test do
    assert_predicate bin/"yt-tui", :executable?
  end
end
