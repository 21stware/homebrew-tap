cask "bowel" do
  arch arm: "arm64", intel: "amd64"

  version "0.5.2"
  sha256 arm:   "b407e4a5f2ea417ba8fc0db210c60e51496e0a6444eb86baaf108acc5b839004",
         intel: "d72b26775ad6e9b20358d07f2527952d92b87e625b49a5164e524998d6b8f523"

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
