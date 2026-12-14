class Kshell < Formula
  desc "Scriptable desktop shell for macOS: bars, launchers, panels, animated workspaces"
  homepage "https://github.com/KaydenVRH/kshell"
  # A universal kshell.app (Apple silicon and Intel) with the themes'
  # wallpapers: nothing to compile.
  url "https://github.com/KaydenVRH/kshell/releases/download/v0.2.0/kshell-0.2.0-macos.tar.gz"
  sha256 "72cf145ddf2fd51ba4dac2400f4a9030fd210f3ea78844a564a2335a36861140"
  license "Unlicense"

  # --HEAD builds from source with the Command Line Tools' Swift 6.
  head do
    url "https://github.com/KaydenVRH/kshell.git", branch: "main"

    resource "wallpapers" do
      url "https://github.com/KaydenVRH/kshell/releases/download/v0.2.0/kshell-wallpapers.tar.gz"
      sha256 "ed117fea76e16c16ce1d123281fef9e8c2f1cd3eb3be0dce6f654c6bdd66d971"
    end
  end

  # AppKit, SwiftUI and ScreenCaptureKit from macOS 14.
  depends_on macos: :sonoma

  def install
    # Signed ad hoc either way: on its first start after `kshell setup`, kshell
    # signs itself with this Mac's "kshell local signing" certificate, so macOS
    # keeps its permissions across upgrades.
    if build.head?
      (buildpath/"wallpapers").install resource("wallpapers")
      ENV["KSHELL_SWIFT_FLAGS"] = "--disable-sandbox"
      ENV["KSHELL_SIGN_IDENTITY"] = "-"
      system "scripts/bundle.sh", "kshell.app"
      prefix.install "kshell.app"
    else
      # The release holds just kshell.app, so Homebrew unpacks into it.
      (prefix/"kshell.app").install Dir["*"]
    end
    bin.install_symlink prefix/"kshell.app/Contents/MacOS/kshell"
  end

  service do
    run [opt_prefix/"kshell.app/Contents/MacOS/kshell"]
    # Back after a crash; not after kshell exits on purpose.
    keep_alive crashed: true
    process_type :interactive
    environment_variables PATH: std_service_path_env
    log_path var/"log/kshell.log"
    error_log_path var/"log/kshell.log"
  end

  def caveats
    <<~EOS
      Finish with:
        kshell setup

      It writes a starter config (~/.config/kshell/config.toml), puts the
      themes' files in place for kitty, neovim and Claude Code, makes the
      certificate that keeps kshell's permissions across upgrades, starts kshell
      at login, asks for Screen Recording and Accessibility, and shows the lines
      AeroSpace needs. `kshell doctor` checks it all again any time.

      kshell works with AeroSpace:
        brew install --cask nikitabobko/tap/aerospace
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/kshell --version")
  end
end
