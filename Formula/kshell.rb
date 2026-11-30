class Kshell < Formula
  desc "Scriptable desktop shell for macOS: bars, launchers, panels, animated workspaces"
  homepage "https://github.com/KaydenVRH/kshell"
  # A universal kshell.app (Apple silicon and Intel) with the themes'
  # wallpapers: nothing to compile.
  url "https://github.com/KaydenVRH/kshell/releases/download/v0.1.1/kshell-0.1.1-macos.tar.gz"
  sha256 "07cff42fbc3a80bba9ddc7578937e4d81432f09a92c69ac5c5497c2c662ac75f"
  license "Unlicense"

  # --HEAD builds from source with the Command Line Tools' Swift 6.
  head do
    url "https://github.com/KaydenVRH/kshell.git", branch: "main"

    resource "wallpapers" do
      url "https://github.com/KaydenVRH/kshell/releases/download/v0.1.1/kshell-wallpapers.tar.gz"
      sha256 "461eff462c074ffc6b723ce7f77a705e1005f7b66380e2b943579444d605eb02"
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
