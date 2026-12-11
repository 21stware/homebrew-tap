cask "bowel" do
  arch arm: "arm64", intel: "amd64"

  version "0.5.3"
  sha256 arm:   "5e420cd7bd3e73016b76ea805cbd759b09d75b0fb8b05cfabc049b614973fb5f",
         intel: "1124e69858e1fa9f71f82ee87522016f26e3acc7fb11c5a95a09935110689689"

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
