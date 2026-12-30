cask "omnidoc" do
  version "1.2.2"
  sha256 "b1f84ab4d11ea3c471414dff1cea4735002366a1e31b92ac4e7436264b9fdb25"

  url "https://github.com/omnidocai/omnidoc/releases/download/v#{version}/OmniDoc-#{version}-macOS-x64.dmg",
      verified: "github.com/omnidocai/omnidoc/"
  name "OmniDoc"
  desc "Offline office suite and 259-language document translator"
  homepage "https://omnidoc.top/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :monterey"

  app "OmniDoc.app"

  zap trash: [
    "~/Library/Application Support/OmniDoc",
    "~/Library/Caches/top.omnidoc.desktop",
    "~/Library/Preferences/top.omnidoc.desktop.plist",
  ]

  caveats do
    requires_rosetta
  end
end
