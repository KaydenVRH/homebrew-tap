class YtTui < Formula
  desc "Search and watch YouTube in the terminal, with real video and sound in sync"
  homepage "https://github.com/KaydenVRH/yt-tui"
  # A universal binary (Apple silicon and Intel): nothing to compile.
  url "https://github.com/KaydenVRH/yt-tui/releases/download/v0.3.0/yt-tui-0.3.0-macos.tar.gz"
  sha256 "a62c66835dc5820beaef7da7b5cd2ecd6c417687a4c061a36e35ed701f4a7907"
  license "Unlicense"

  # --HEAD builds from source.
  head do
    url "https://github.com/KaydenVRH/yt-tui.git", branch: "main"
    depends_on "rust" => :build
  end

  depends_on :macos
  depends_on "ffmpeg"
  depends_on "mpv"
  depends_on "yt-dlp"

  def install
    if build.head?
      system "cargo", "install", *std_cargo_args
    else
      bin.install "yt-tui"
    end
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
