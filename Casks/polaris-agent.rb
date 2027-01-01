cask "polaris-agent" do
  version "0.10.30"
  sha256 "9f3fa1b86e06995b97387fbba21670dfa095034474e1adfbdbde464b068b42bd"

  url "https://downloads.polarisloop.ai/releases/v0.10.30/Polaris-Agent-0.10.30-macOS-arm64.dmg"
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
