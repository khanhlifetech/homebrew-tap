cask "health-mcp" do
  version "0.1.0"
  sha256 "fc79cf35f488856558b03598462d68bfde655c4f7eb9d28e5d74dc4a2e991bae"

  url "https://github.com/khanhlifetech/health-mcp-releases/releases/download/v#{version}/Health-MCP-#{version}.dmg",
      verified: "github.com/khanhlifetech/health-mcp-releases/"
  name "Health MCP"
  desc "Menu-bar app that brings iPhone Apple Health data to local AI apps via MCP"
  homepage "https://healthmcp.khanhlifetech.com/"

  livecheck do
    url "https://healthmcp.khanhlifetech.com/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: ">= :sonoma"

  app "Health MCP.app"
  binary "#{appdir}/Health MCP.app/Contents/Resources/healthmcp"

  zap trash: [
    "~/Library/Application Support/HealthMCP",
    "~/Library/Caches/com.khanhlifetech.healthdatamcp.mac",
    "~/Library/HTTPStorages/com.khanhlifetech.healthdatamcp.mac",
    "~/Library/Preferences/com.khanhlifetech.healthdatamcp.mac.plist",
  ]
end
