cask "trinity-chat@next" do
  version "0.10.0-next.1"
  sha256 "b1f4bf1601fcc2ae91e9a155b05261073344cede38249aed0e546ab9ca8625ba"

  url "https://github.com/quwisky/trinity-matrix-client/releases/download/v#{version}/Trinity-Chat-#{version}-arm64-mac.zip"
  name "Trinity Chat Next"
  desc "End-to-end encrypted Matrix client"
  homepage "https://github.com/quwisky/trinity-matrix-client"

  livecheck do
    url :url
    regex(/^v?(\d+(?:\.\d+)+-next\.\d+)$/i)
    strategy :git
  end

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Trinity Chat Next.app"

  zap trash: [
    "~/Library/Application Support/Trinity Chat Next",
    "~/Library/Application Support/Trinity Next",
    "~/Library/Caches/dev.trinityproject.trinity.next",
    "~/Library/Logs/Trinity Chat Next",
    "~/Library/Logs/Trinity Next",
    "~/Library/Preferences/dev.trinityproject.trinity.next.plist",
    "~/Library/Saved Application State/dev.trinityproject.trinity.next.savedState",
  ]
end
