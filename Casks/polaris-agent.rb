cask "polaris-agent" do
  version "0.10.29"
  sha256 "40b20b7555a61b55e1a5d6606227a15b5eda7d77ea0f38d70fc596278666a441"

  url "https://downloads.polarisloop.ai/releases/v0.10.29/Polaris-Agent-0.10.29-macOS-arm64.dmg"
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
