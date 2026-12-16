cask "yaime" do
  version "0.3.0"
  sha256 "b3c026a9796fe1b29be0a6bbf2894cfe84d46209e6738a1c6a8daa1608545efc"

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
