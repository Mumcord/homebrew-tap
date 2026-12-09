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
      url "https://github.com/Mumcord/mumcord/releases/download/v0.12.1/Mumcord_0.12.1_amd64.AppImage"
      sha256 "c8cadd6962aed8acfdc5447fad53f9e0396906dc277a0c2b901ee3106608ad0f"
    end
    on_arm do
      url "https://github.com/Mumcord/mumcord/releases/download/v0.12.1/Mumcord_0.12.1_aarch64.AppImage"
      sha256 "d4f62f19b10baf48119f460f099eb6ec7ec17bf791e32c4f8fc4f8ae4b6ed257"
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
