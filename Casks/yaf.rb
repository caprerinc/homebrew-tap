cask "yaf" do
  version "2.0,26"
  sha256 "f2c687636a65e322a7ad980ef5b7ba146a215227eea1615ef6ce097a28894440"

  url "https://yaf.caprer.co.jp/downloads/macos/YAF-#{version.csv.first}-#{version.csv.second}-arm64.dmg"
  name "YAF"
  name "Yet Another File Manager"
  desc "Drag-first native 4-pane macOS file manager"
  homepage "https://yaf.caprer.co.jp/"

  livecheck do
    url "https://yaf.caprer.co.jp/updates/macos/latest.json"
    strategy :json do |json|
      next if json["version"].blank? || json["build"].blank?

      "#{json["version"]},#{json["build"]}"
    end
  end

  depends_on macos: ">= :sonoma"
  depends_on arch: :arm64

  app "YAF.app"

  zap trash: [
    "~/Library/Application Scripts/jp.co.caprer.yaf",
    "~/Library/Application Support/YAF",
    "~/Library/Containers/jp.co.caprer.yaf",
    "~/Library/Preferences/jp.co.caprer.yaf.plist",
  ]
end
