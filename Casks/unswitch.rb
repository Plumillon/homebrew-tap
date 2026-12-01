cask "unswitch" do
  version "0.1.6"
  sha256 "ea7c2fc9c53cd321a2c7fb08b7e68d2f4eb3118ca59a334c53f5ef54b0970c91"

  url "https://github.com/Plumillon/unswitch/releases/download/v#{version}/Unswitch-#{version}.dmg"
  name "Unswitch"
  desc "Calm menu-bar companion for people running several AI coding agents"
  homepage "https://github.com/Plumillon/unswitch"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "Unswitch.app"
  binary "#{appdir}/Unswitch.app/Contents/Helpers/unswitch"

  uninstall quit: "com.plumillon.unswitch"

  zap trash: "~/.unswitch"

  caveats <<~EOS
    Before uninstalling, remove Unswitch's hooks from your agents:
      unswitch disconnect
  EOS
end
