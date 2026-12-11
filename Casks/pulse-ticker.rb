cask "pulse-ticker" do
  version "0.19.0"
  sha256 "d8b2e3ed43e567932f2d2829332b6d8584511589d910bbe992c267aedc4bb659"

  url "https://www.pulseticker.app/download?version=#{version}"
  name "Pulse"
  desc "Menu bar tracker for stocks, crypto and prediction markets"
  homepage "https://www.pulseticker.app/"

  livecheck do
    url "https://www.pulseticker.app/download"
    regex(/[?&]version=v?(\d+(?:\.\d+)+)/i)
    strategy :header_match
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Pulse.app"

  zap trash: [
    "~/Library/Caches/app.pulse.mac",
    "~/Library/Caches/Pulse",
    "~/Library/Containers/app.pulse.mac",
    "~/Library/HTTPStorages/app.pulse.mac",
    "~/Library/Preferences/app.pulse.mac.plist",
  ]
end
