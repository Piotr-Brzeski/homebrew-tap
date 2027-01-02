cask "displaycontrol" do
  version "1.1"
  sha256 "9e895339cefd5900ffc228defe2eeb71725c27c52427927a6e6b48e187067d64"

  url "https://github.com/Piotr-Brzeski/displaycontrol-releases/releases/download/v#{version}/DisplayControl-#{version}.zip"
  name "DisplayControl"
  desc "Menu bar app for enabling and disabling displays"
  homepage "https://brzeski.net/displaycontrol/"

  livecheck do
    url "https://github.com/Piotr-Brzeski/displaycontrol-releases/releases/latest/download/latest.json"
    strategy :json do |json|
      json["version"]
    end
  end

  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "DisplayControl.app"

  uninstall quit: "net.brzeski.DisplayControl"

  zap trash: [
    "~/Library/Application Scripts/net.brzeski.DisplayControl",
    "~/Library/Containers/net.brzeski.DisplayControl",
  ]
end
