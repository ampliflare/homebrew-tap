cask "mental-menubar" do
  version "0.1.0"
  sha256 "30873653403a0251b331b2e54e00f397e86167bb2585c551cfdd07437e82a966"

  url "https://github.com/ampliflare/mental-menubar/releases/download/v#{version}/Mental-Menubar-#{version}.zip"
  name "Mental Menubar"
  desc "Open the menu bar items hidden under the notch"
  homepage "https://github.com/ampliflare/mental-menubar"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :sonoma"

  app "Mental Menubar.app"

  uninstall quit: "com.ampliflare.mentalmenubar"

  zap trash: [
    "~/Library/Logs/Mental Menubar.log",
    "~/Library/Preferences/com.ampliflare.mentalmenubar.plist",
  ]
end
