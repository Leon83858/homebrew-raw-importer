cask "raw-importer" do
  version "3.1.0"
  sha256 "a6834fc88f437d1bbf55fc42ecd687d3c140cc03232dfbcfdee1e276812ecbac"

  url "https://github.com/Leon83858/RAW_Importer/releases/download/v#{version}/RAW.Importer_#{version}_Mac.dmg"
  name "RAW Importer"
  desc "Import camera RAW and image files into date-based folders"
  homepage "https://github.com/Leon83858/RAW_Importer"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on :macos

  app "RAW Importer.app"

  uninstall quit: "com.projectbuilder.rawimportercs"

  caveats <<~EOS
    This app is unsigned and not notarized. If Gatekeeper blocks launch,
    Control-click the app in Applications and choose Open.
  EOS
end
