cask "pulse-ticker" do
  version "0.17.1"
  sha256 "602db1b0a3a852bea559f499523ec5fc1b4faefb2e109b2869b5daf0e8619599"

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
