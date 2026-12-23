cask "tillbrooklyn" do
  version "1.3.0"
  sha256 "e53cbc4645a3b754328a8723c5f728d249205df8dec19b43f8e99733e89e1138"

  url "https://wunderlab-dev.vercel.app/tillbrooklyn/Tillbrooklyn-#{version}.dmg"
  name "Tillbrooklyn"
  desc "Keeps your Mac awake while AI coding agents are working"
  homepage "https://wunderlab-dev.vercel.app/tillbrooklyn"

  livecheck do
    url "https://wunderlab-dev.vercel.app/tillbrooklyn/version.json"
    strategy :json do |json|
      json["version"]
    end
  end

  depends_on macos: ">= :tahoe"

  app "Tillbrooklyn.app"

  uninstall quit:      "com.lukaszwos.tillbrooklyn",
            launchctl: "com.lukaszwos.tillbrooklyn.helper"

  zap trash: [
    "~/Library/Application Support/Tillbrooklyn",
    "~/Library/Preferences/com.lukaszwos.tillbrooklyn.plist",
  ]

  caveats <<~EOS
    If you connected agents to Tillbrooklyn, remove their hooks first in
    Settings → Agent hooks before uninstalling; that restores their settings files.
  EOS
end
