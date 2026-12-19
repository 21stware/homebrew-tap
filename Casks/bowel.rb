cask "bowel" do
  arch arm: "arm64", intel: "amd64"

  version "0.5.9"
  sha256 arm:   "3794c2cea7054b7937270d53d2efcb7d50716c541cf15a0afa6dcb40369433b0",
         intel: "8ec81e8ec91bb01cefec69b25c867d2b16b9e66ad35cdef294d02b56962bee56"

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
