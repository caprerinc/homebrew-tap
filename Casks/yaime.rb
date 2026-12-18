cask "yaime" do
  version "0.6.0"
  sha256 "0b07a9eb16e4a9f7f107e78ac19efc13854299ba7c11c503b9df2a80953d2df7"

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
    2 回目以降の brew upgrade はログアウト不要で自動再登録されます（主要バージョン更新時に入力モードが出ない場合のみ入力ソース切替または再ログインをお試しください）。
  EOS
end
