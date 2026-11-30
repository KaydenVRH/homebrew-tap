class Kshell < Formula
  desc "Scriptable desktop shell for macOS: bars, launchers, panels, animated workspaces"
  homepage "https://github.com/KaydenVRH/kshell"
  url "https://github.com/KaydenVRH/kshell/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "928aeff825d76decaf75a2c1861ee70d637dc0b4a95cc004b9122c12670f52a2"
  license "Unlicense"
  head "https://github.com/KaydenVRH/kshell.git", branch: "main"

  # AppKit, SwiftUI and ScreenCaptureKit from macOS 14. The Command Line
  # Tools' Swift 6 is enough to build it; Xcode isn't needed.
  depends_on macos: :sonoma

  # The themes' wallpapers, kept out of the source repo for their size.
  resource "wallpapers" do
    url "https://github.com/KaydenVRH/kshell/releases/download/v0.1.0/kshell-wallpapers.tar.gz"
    sha256 "815f734f475e9510324f0c48cb4542038cccd042b6189d2ca0f739cc7e0885ae"
  end

  def install
    (buildpath/"wallpapers").install resource("wallpapers")
    ENV["KSHELL_SWIFT_FLAGS"] = "--disable-sandbox"
    # Ad hoc here: the build can't reach the keychain. On its first start,
    # kshell signs itself with this Mac's "kshell local signing" certificate
    # (made by `kshell setup`), so macOS keeps its permissions across upgrades.
    ENV["KSHELL_SIGN_IDENTITY"] = "-"
    system "scripts/bundle.sh", "kshell.app"
    prefix.install "kshell.app"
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

      It writes a starter config (~/.config/kshell/config.toml), makes the
      certificate that keeps kshell's permissions across upgrades, starts kshell
      at login, asks for Screen Recording and Accessibility, and shows the lines
      AeroSpace needs. `kshell doctor` checks it all again any time.

      kshell works with AeroSpace:
        brew install --cask nikitabobko/tap/aerospace
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/kshell --version")
    assert_match "kshell", shell_output("#{bin}/kshell --help")
  end
end
