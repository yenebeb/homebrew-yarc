cask "yarc" do
  arch arm: "arm64", intel: "x64"

  version "0.4.26"
  sha256 arm:   "0737640bf092c1e43cd0a0eabd71d5486e13abd390f63fbcb46edd04aeeb7d41",
         intel: "b4a85692fd5b2ce44dbc2e1f841634ba931e5ce78e5a62989fa7f98cc287edb0"

  url "https://github.com/yenebeb/yarc/releases/download/v#{version}/YARC-#{version}-#{arch}.dmg",
      verified: "github.com/yenebeb/yarc/"
  name "YARC"
  desc "Open-source replacement for the Arc browser"
  homepage "https://yarc.app/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: ">= :ventura"

  app "YARC.app"

  uninstall quit: "org.arcshell.browser"
end
