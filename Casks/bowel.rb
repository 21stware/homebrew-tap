cask "bowel" do
  arch arm: "arm64", intel: "amd64"

  version "0.5.6"
  sha256 arm:   "e871beb5921692f1f1729e4215e8e50b88323cd79accd0e83e6218e375326796",
         intel: "33ccbfd9bd0cf9c9dacb96ea04cc70a235916cb9548ab73f7c82efc78ed8b8b1"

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
