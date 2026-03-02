class OpenclawRotator < Formula
  desc "OpenClaw account auto-rotation, watchdog, and CLI wrappers"
  homepage "https://github.com/seankim-business/openclaw-rotator"
  url "https://github.com/seankim-business/openclaw-rotator/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "59bd16faee553fb6b8c77396f232d8ee4fc148f66a8eb0d9d8925a031a3191fd"
  license "MIT"
  version "1.0.0"

  depends_on :macos

  def install
    bin.install "bin/openclaw-watchdog"
    bin.install "bin/openclaw-codex"
    bin.install "bin/openclaw-claude"
    (share/"openclaw-rotator").install "launchd", "config"
    bin.install "setup" => "openclaw-rotator-setup"
    bin.install "uninstall" => "openclaw-rotator-uninstall"
  end

  def caveats
    <<~EOS
      Run setup to complete installation:
        openclaw-rotator-setup

      Then add your codex accounts:
        caam add codex <profile-name>

      To uninstall:
        openclaw-rotator-uninstall
        brew uninstall openclaw-rotator
    EOS
  end

  test do
    assert_predicate bin/"openclaw-watchdog", :exist?
    assert_predicate bin/"openclaw-codex", :exist?
    assert_predicate bin/"openclaw-rotator-setup", :exist?
  end
end
