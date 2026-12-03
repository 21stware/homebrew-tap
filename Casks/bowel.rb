cask "bowel" do
  arch arm: "arm64", intel: "amd64"

  version "0.4.13"
  sha256 arm:   "aa65ea402090ae343b7a9f9df58f83e2794fbe4f80f3a5b41361c78c86d7cb5a",
         intel: "63f6bbd9b1605cde552ccc5fab5b42084c90ec489a250d3d333f2d9590f2e958"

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
