cask "polaris-agent" do
  version "0.10.17"
  sha256 "19b19fee27ad867688c318caa2a27aad829645fa9c3b4ea06d781214b5bf7289"

  url "https://downloads.polarisloop.ai/releases/v0.10.17/Polaris-Agent-0.10.17-macOS-arm64.dmg"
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
  depends_on macos: ">= :sonoma"

  app "Polairs-Agent.app"
  binary "#{appdir}/Polairs-Agent.app/Contents/MacOS/polairs-agent-cli", target: "polaris-agent"

  zap trash: [
    "~/Library/Application Support/Polairs-Agent",
    "~/Library/Preferences/com.polairs.agent.plist",
  ]
end
