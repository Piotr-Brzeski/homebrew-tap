cask "displaycontrol" do
  version "1.0"
  sha256 "34b1c8bfa46e32c187897451114ddaa07af3142dcb8236e7abaffe9f2b0e96fd"

  url "https://github.com/Piotr-Brzeski/displaycontrol-releases/releases/download/v#{version}/DisplayControl-#{version}.zip",
      verified: "github.com/Piotr-Brzeski/displaycontrol-releases/"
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
