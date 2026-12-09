cask "health-mcp" do
  version "0.1.2"
  sha256 "6e56c0d2e32f8553bff6d1fc898246b5b11f7ec4cabb9e3114eb3c179964ad35"

  url "https://github.com/khanhlifetech/health-mcp-releases/releases/download/v#{version}/Health-MCP-#{version}.dmg"
  name "Health MCP"
  desc "Menu-bar app that brings iPhone Apple Health data to local AI apps via MCP"
  homepage "https://healthmcp.khanhlifetech.com/"

  livecheck do
    url "https://healthmcp.khanhlifetech.com/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Health MCP.app"
  binary "#{appdir}/Health MCP.app/Contents/Resources/healthmcp"

  zap trash: [
    "~/Library/Application Support/HealthMCP",
    "~/Library/Caches/com.khanhlifetech.healthdatamcp.mac",
    "~/Library/HTTPStorages/com.khanhlifetech.healthdatamcp.mac",
    "~/Library/Preferences/com.khanhlifetech.healthdatamcp.mac.plist",
  ]
end
