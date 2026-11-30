class Lwp < Formula
  desc "Live wallpapers for macOS: looping videos and Metal shader skies"
  homepage "https://github.com/KaydenVRH/lwp"
  url "https://github.com/KaydenVRH/lwp/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "f9b1a3ef8186add0c8c55cb3eb2c238f3771f053aa403c45805d024cd32e829e"
  license "Unlicense"
  head "https://github.com/KaydenVRH/lwp.git", branch: "main"

  depends_on "rust" => :build
  depends_on :macos

  def install
    system "cargo", "install", *std_cargo_args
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
