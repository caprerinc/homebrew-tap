cask "yaime" do
  version "0.1.0"
  sha256 "ffcc6cb789d105b19e7547d135bc86d62094d96d168b878c158d0837bc4e28a5"

  url "https://yaime.caprer.co.jp/downloads/macos/YAIME-#{version}-arm64.dmg"
  name "YAIME"
  desc "Mode-less Japanese and English incremental-conversion IME for macOS"
  homepage "https://yaime.caprer.co.jp/"

  livecheck do
    url "https://yaime.caprer.co.jp/updates/macos/latest.json"
    strategy :json do |json|
      json["version"]
    end
  end

  depends_on macos: ">= :sonoma"
  depends_on arch: :arm64

  input_method "YAIME.app"

  caveats <<~EOS
    YAIME を使うには、初回のみログアウト・再ログイン後に
    システム設定 > キーボード > 入力ソース から「YAIME（日英自動）」を追加してください。
  EOS

  zap trash: [
    "~/Library/Application Support/YAIME",
    "~/Library/Preferences/dev.yaime.inputmethod.YAIME.plist",
  ]
end
