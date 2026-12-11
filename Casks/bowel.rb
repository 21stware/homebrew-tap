cask "bowel" do
  arch arm: "arm64", intel: "amd64"

  version "0.5.1"
  sha256 arm:   "904a7bf37eb47a51c7e95d43e25e854b3c7021748054e44f872e2cd0814d0ad6",
         intel: "c30412fd57edc781a78229217bc30439844c79478f781096fe284eaf4262e5df"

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
