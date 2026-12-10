cask "pulse-ticker" do
  version "0.18.1"
  sha256 "ce7822d2b20aa859a09ea16fb73e88f66f22b46d379d4893c136778d840b4e95"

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
