cask "yaime" do
  version "0.2.0"
  sha256 "c60fb811dd2eb0e07a1b722f5a11615db2fc6da6b1c4fb7b845504f091b88e8e"

  url "https://yaime.caprer.co.jp/downloads/macos/YAIME-#{version}-arm64.pkg"
  name "YAIME"
  desc "Mode-less Japanese and English incremental-conversion IME"
  homepage "https://yaime.caprer.co.jp/"

  livecheck do
    url "https://yaime.caprer.co.jp/updates/macos/latest.json"
    strategy :json do |json|
      json["version"]
    end
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  pkg "YAIME-#{version}-arm64.pkg"

  uninstall signal:  ["TERM", "dev.yaime.inputmethod.YAIME"],
            pkgutil: "dev.yaime.inputmethod.YAIME.pkg"

  zap trash: [
    "~/Library/Application Support/YAIME",
    "~/Library/Preferences/dev.yaime.inputmethod.YAIME.plist",
  ]

  caveats <<~EOS
    YAIME を使うには、初回のみログアウト・再ログイン後に
    システム設定 > キーボード > 入力ソース から「YAIME（日英自動）」を追加してください。
  EOS
end
