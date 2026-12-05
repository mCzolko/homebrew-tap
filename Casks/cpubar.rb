cask "cpubar" do
  version "1.0.0"
  sha256 "52f317020356f1fcbc8c232dfabdd4c7263c93054f8b0cac026ddfe2acddc91f"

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
