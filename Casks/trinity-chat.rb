cask "trinity-chat" do
  version "0.10.0"
  sha256 "a1fd72a36a2b050c5306aa1c8beefea38b3be48463290701f23e0cce926b737e"

  url "https://github.com/quwisky/trinity-matrix-client/releases/download/v#{version}/Trinity-Chat-#{version}-arm64-mac.zip"
  name "Trinity Chat"
  desc "End-to-end encrypted Matrix client"
  homepage "https://github.com/quwisky/trinity-matrix-client"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Trinity Chat.app"

  zap trash: [
    "~/Library/Application Support/Trinity Chat",
    "~/Library/Application Support/Trinity",
    "~/Library/Caches/dev.trinityproject.trinity",
    "~/Library/Logs/Trinity Chat",
    "~/Library/Logs/Trinity",
    "~/Library/Preferences/dev.trinityproject.trinity.plist",
    "~/Library/Saved Application State/dev.trinityproject.trinity.savedState",
  ]
end
