cask "bowel" do
  arch arm: "arm64", intel: "amd64"

  version "0.5.7"
  sha256 arm:   "b070cd92a736bffd749b8ebefc9a62d5d8d19e4112c0b14fedb05fc9c116ffd7",
         intel: "b37f7ab0b8611eeac897a380aac2a6826323cf8d4b3623f88b816bf52124f72f"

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
