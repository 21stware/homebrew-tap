cask "bowel" do
  arch arm: "arm64", intel: "amd64"

  version "0.5.4"
  sha256 arm:   "7c827cee6ae332a773fbc27456810401ec147587f6057178ebe6eef99af854bc",
         intel: "16be6f579f24e2a00f68d3acd9a8f7360dd1cb1ee66a9480abb089cec3791bb6"

  url "https://github.com/21stware/bowel/releases/download/v#{version}/bowel-#{version}-#{arch}.dmg"
  name "bowel"
  desc "Desktop client for mihomo"
  homepage "https://bowel.dev/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :monterey

  app "bowel.app"
  binary "#{appdir}/bowel.app/Contents/MacOS/bowel"

  uninstall quit: "dev.moho.app"

  zap trash: "~/Library/Application Support/bowel"
end
