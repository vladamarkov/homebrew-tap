cask "kvotar" do
  version "0.3.0-beta.12,21"
  sha256 "46f84799b80a33815ad1fbfa2749be00f0e72494436d0dc8c076067ecb999b55"

  url "https://updates.kvotar.com/builds/Kvotar-#{version.csv.first}-build.#{version.csv.second}-macos-universal.zip"
  name "Kvotar"
  desc "Menu bar monitor for Claude Code and Codex quota"
  homepage "https://kvotar.com/"

  # The feed's shortVersionString has no beta label; the label is only in the file name.
  livecheck do
    url "https://updates.kvotar.com/appcast.xml"
    strategy :sparkle do |item|
      match = item.url&.match(/Kvotar-(.+)-build\.(\d+)-macos-universal\.zip/i)
      next if match.blank?

      "#{match[1]},#{match[2]}"
    end
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Kvotar.app"

  uninstall quit: "com.vladimirmarkovic.kvotar"

  zap trash: [
    "~/Library/Application Support/Kvotar",
    "~/Library/Caches/com.vladimirmarkovic.kvotar",
    "~/Library/HTTPStorages/com.vladimirmarkovic.kvotar",
    "~/Library/Logs/Kvotar",
    "~/Library/Preferences/com.vladimirmarkovic.kvotar.plist",
    "~/Library/WebKit/com.vladimirmarkovic.kvotar",
  ]
end
