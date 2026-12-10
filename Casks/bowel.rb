cask "bowel" do
  arch arm: "arm64", intel: "amd64"

  version "0.5.0"
  sha256 arm:   "203697a54223e1b31744408542130b9807deff2ab2e8d018f059c06cff3ddde2",
         intel: "cd6f1a6443d0d24dad0af35fb53159bd5505fd7f78ff9659d7ec1e3fff2372ad"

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
