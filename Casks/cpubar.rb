cask "cpubar" do
  version "1.0.1"
  sha256 "f14b6721c32d685b3dbc8b5bccc6ba48134070c8405a27b7e0a071bbf838aaed"

  url "https://github.com/mCzolko/CPUBar/releases/download/v#{version}/CPUBar-#{version}.dmg"
  name "CPUBar"
  desc "Menu bar app showing CPU load and temperature"
  homepage "https://github.com/mCzolko/CPUBar"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "CPUBar.app"

  uninstall quit: "cz.decosoft.cpubar"

  zap trash: "~/Library/Preferences/cz.decosoft.cpubar.plist"
end
