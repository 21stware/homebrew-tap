cask "bowel" do
  arch arm: "arm64", intel: "amd64"

  version "0.5.8"
  sha256 arm:   "8a373c56d81a48fdb03e971c33565fba768ec7b5d0cf32024f3c4f02cf4e2068",
         intel: "6ab21947149d91a96c64b7d32a263e791de584fd532a64cc51ef30017a087665"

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
