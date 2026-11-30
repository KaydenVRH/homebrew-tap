class Lwp < Formula
  desc "Live wallpapers for macOS: looping videos and Metal shader skies"
  homepage "https://github.com/KaydenVRH/lwp"
  # A universal binary (Apple silicon and Intel): nothing to compile.
  url "https://github.com/KaydenVRH/lwp/releases/download/v0.1.0/lwp-0.1.0-macos.tar.gz"
  sha256 "efc6a3d59be2dfff5e587241ad23339ec52c45acd0d5435453cca25b8c8ec15a"
  license "Unlicense"

  # --HEAD builds from source.
  head do
    url "https://github.com/KaydenVRH/lwp.git", branch: "main"
    depends_on "rust" => :build
  end

  depends_on :macos

  def install
    if build.head?
      system "cargo", "install", *std_cargo_args
    else
      bin.install "lwp"
    end
  end

  def caveats
    <<~EOS
      Set a wallpaper and keep it at login:
        lwp set-builtin eclipse     # or: lwp set ~/Movies/loop.mp4
        lwp autostart-on
    EOS
  end

  test do
    assert_match "lwp", shell_output("#{bin}/lwp --help")
  end
end
