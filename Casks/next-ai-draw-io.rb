cask "next-ai-draw-io" do
  version "0.5.2"
  sha256 "a17b14a9f789f7b08875a5e4007a74a814559acaf7f3c66d28df2896f4e5a3a6"

  url "https://github.com/DayuanJiang/next-ai-draw-io/releases/download/v#{version}/Next-AI-Draw.io-#{version}-arm64.dmg"
  name "Next AI Draw.io"
  desc "Next-generation AI-powered diagram editor based on Draw.io"
  homepage "https://github.com/DayuanJiang/next-ai-draw-io"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Next AI Draw.io.app"

  zap trash: [
    "~/Library/Application Support/Next AI Draw.io",
    "~/Library/Application Support/next-ai-draw-io",
    "~/Library/Preferences/com.electron.next-ai-draw-io.plist",
    "~/Library/Saved Application State/com.electron.next-ai-draw-io.savedState",
  ]
end
