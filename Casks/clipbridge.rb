cask "clipbridge" do
  version "0.1.2"
  sha256 "d3359891e267fb659b67add04c31ba952a68bf4de4af3bdb9f0356f3aa5152ea"

  url "https://github.com/Launch-Bit/clipbridge/releases/download/v#{version}/ClipBridge.zip"
  name "ClipBridge"
  desc "Clipboard sync between an Android phone and a Mac over USB"
  homepage "https://github.com/Launch-Bit/clipbridge"

  depends_on cask: "android-platform-tools"
  depends_on macos: :ventura

  app "ClipBridge/ClipBridge.app"

  # The app is not notarized, so clear the download flag to let macOS open it.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/ClipBridge.app"], must_succeed: false
  end

  uninstall quit: "dev.clipbridge.mac"

  caveats <<~TEXT
    ClipBridge is not notarized by Apple.
    Everything you copy is synced, including passwords that apps do not mark as sensitive.

    On the Android phone (14 or later), once:
      1. Settings > About phone: tap "Build number" 7 times.
      2. Settings > System > Developer options: turn on "USB debugging".
      3. Connect the USB cable and tap "Allow".

    Start it with:  open -a ClipBridge
    It appears as a clipboard icon in the menu bar.
  TEXT
end
