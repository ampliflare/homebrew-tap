cask "mental-menubar" do
  version "0.1.1"
  sha256 "43f308fccfd43f000fb6a79c8dbcb4a671629569304012e0b9aa82d2ae023985"

  url "https://github.com/ampliflare/mental-menubar/releases/download/v#{version}/Mental-Menubar-#{version}.zip"
  name "Mental Menubar"
  desc "Open the menu bar items hidden under the notch"
  homepage "https://github.com/ampliflare/mental-menubar"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "Mental Menubar.app"

  uninstall quit: "com.ampliflare.mentalmenubar"

  zap trash: [
    "~/Library/Logs/Mental Menubar.log",
    "~/Library/Preferences/com.ampliflare.mentalmenubar.plist",
  ]
end
