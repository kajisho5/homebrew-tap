cask "terrapin" do
  version "0.1.1"
  sha256 "333344b11dfbdda81e02b328678b24c24e373955a94dc4ac4b26ed6a862f49d7"

  url "https://github.com/kajisho5/Terrapin/releases/download/v#{version}/Terrapin-#{version}.dmg"
  name "Terrapin"
  desc "Git status badges and shortcut menus in Finder"
  homepage "https://github.com/kajisho5/Terrapin"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "Terrapin.app"
  # コマンドラインの terrapin（アプリの束の中にある）を $(brew --prefix)/bin にリンクする（Cask Cookbook の binary）。
  binary "#{appdir}/Terrapin.app/Contents/Helpers/terrapin"

  # 実行の順番は Homebrew が決める: early_script → launchctl → quit。
  # early_script: アプリ自身の --unregister-agent で常駐サービスの登録を外す（README のアンインストール手順と同じ）。
  uninstall early_script: {
              executable:   "/Applications/Terrapin.app/Contents/MacOS/Terrapin",
              args:         ["--unregister-agent"],
              must_succeed: false,
            },
            launchctl:    "com.seventh-well.terrapin.agent",
            quit:         "com.seventh-well.terrapin"

  # brew uninstall --zap のときだけ消すもの（アプリのコードから確かめたものだけ）。
  zap trash: [
    "~/Library/Application Support/Terrapin",
    "~/Library/Group Containers/*.com.seventh-well.terrapin.shared",
    "~/Library/Preferences/com.seventh-well.terrapin.plist",
  ]
end
