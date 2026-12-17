cask "yaf" do
  version "2.0,24"
  sha256 "25ab61a2102843a0adae0eb6b50d45e55f9e8a6853a51938d917e4f5d91c80cc"

  url "https://yaf.caprer.co.jp/downloads/macos/YAF-#{version.csv.first}-#{version.csv.second}-arm64.dmg"
  name "YAF"
  name "Yet Another File Manager"
  desc "Native 4-pane macOS file manager & coding agent Git/APFS monitor"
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
