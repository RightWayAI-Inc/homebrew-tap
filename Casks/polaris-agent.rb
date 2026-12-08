cask "polaris-agent" do
  version "0.10.21"
  sha256 "2c27ff08674a6a3b307c17de69fbea5a0e5e976d84a54ec1ce6d01c5caba00be"

  url "https://downloads.polarisloop.ai/releases/v0.10.21/Polaris-Agent-0.10.21-macOS-arm64.dmg"
  depends_on arch: :arm64
  name "Polaris Agent"
  desc "Local-first AI coding and multi-agent desktop workspace"
  homepage "https://polarisloop.ai"

  livecheck do
    url "https://downloads.polarisloop.ai/latest-mac.json"
    strategy :json do |json|
      json["version"]
    end
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Polairs-Agent.app"
  binary "#{appdir}/Polairs-Agent.app/Contents/MacOS/polairs-agent-cli", target: "polaris-agent"

  zap trash: [
    "~/Library/Application Support/Polairs-Agent",
    "~/Library/Preferences/com.polairs.agent.plist",
  ]
end
