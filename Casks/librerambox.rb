cask "librerambox" do
  version "0.13.0"
  sha256 "b46372857a65f2e01f8a9d4fe1fd10e17689e4a09a05011c05077d2673a1a7fc"

  url "https://github.com/LibreRambox/LibreRambox/releases/download/v#{version}/LibreRambox-#{version}-mac-arm64.dmg"
  name "LibreRambox"
  desc "Free and open source messaging and emailing app combining common web applications"
  homepage "https://github.com/LibreRambox/LibreRambox"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: ">= :monterey"

  app "LibreRambox.app"

  # The app is not notarized: strip the quarantine flag and ad-hoc sign it so
  # Gatekeeper does not block the first launch.
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/LibreRambox.app"],
                   must_succeed: false
    system_command "/usr/bin/codesign",
                   args: ["--force", "--deep", "--sign", "-", "#{appdir}/LibreRambox.app"],
                   must_succeed: false
  end

  zap trash: [
    "~/Library/Application Support/LibreRambox",
    "~/Library/Caches/LibreRambox",
    "~/Library/Preferences/io.github.librerambox.plist",
    "~/Library/Saved Application State/io.github.librerambox.savedState",
  ]
end
