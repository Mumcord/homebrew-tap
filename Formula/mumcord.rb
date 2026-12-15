class Mumcord < Formula
  desc "Voice chat client for Mumble servers"
  homepage "https://mumcord.app/"
  license "AGPL-3.0-only"

  livecheck do
    url :stable
    strategy :github_latest
  end

  depends_on :linux

  on_linux do
    on_intel do
      url "https://github.com/Mumcord/mumcord/releases/download/v0.13.0/Mumcord_0.13.0_amd64.AppImage"
      sha256 "9ecd691b737d1e7fc5afcd2eae12f328ba435dc807f52b722c9ac1758cd7989b"
    end
    on_arm do
      url "https://github.com/Mumcord/mumcord/releases/download/v0.13.0/Mumcord_0.13.0_aarch64.AppImage"
      sha256 "ae06d4a2e1cb7c6ff0f8a377b60d43fe1ab32d343413966e063e26c154192238"
    end
  end

  def install
    appimage = Dir["*.AppImage"].first
    chmod 0755, appimage
    bin.install appimage => "mumcord"
  end

  def caveats
    <<~EOS
      Mumcord is installed as an AppImage at #{opt_bin}/mumcord.

      The AppImage needs FUSE 2 from your distribution:
        Debian/Ubuntu: sudo apt install libfuse2   (Ubuntu 24.04+: libfuse2t64)
        Fedora:        sudo dnf install fuse-libs
        Arch:          sudo pacman -S fuse2
      Without FUSE, start it with: mumcord --appimage-extract-and-run

      H.264 videos (e.g. Twitch in a watch party) need your distribution's gst-libav
      (Debian/Ubuntu: gstreamer1.0-libav, Fedora: gstreamer1-libav, Arch: gst-libav).
      Homebrew's GStreamer cannot be used: the AppImage brings its own GStreamer, which
      only loads plugins built for its version.
    EOS
  end

  test do
    assert_predicate bin/"mumcord", :executable?
  end
end
