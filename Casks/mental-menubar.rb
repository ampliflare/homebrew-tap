cask "mental-menubar" do
  version "0.1.2"
  sha256 "4a01897e802abc21e11b88128c4e5bdf4cefabf8048b4a7ce03402c6dd9d67c7"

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
