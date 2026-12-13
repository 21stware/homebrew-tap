cask "bowel" do
  arch arm: "arm64", intel: "amd64"

  version "0.5.5"
  sha256 arm:   "b20d707b30a40bb44bc2e9d77b08c0f63f27fbf36d351cc55a2203ea94a55d9e",
         intel: "ccfd7678e5df258204f97cc059ab49dda1cf7c68940b25184e052af136d7c1ad"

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
