cask "dau" do
  version "0.1.0-beta.4"
  sha256 "859e546cbe658ddceaf9e4167004518568b0a564c8ac02ae57e5e9b96c19ca56"

  url "https://github.com/codefastlabs/dau/releases/download/v#{version}/dau-#{version}.dmg"
  name "Dấu"
  desc "Vietnamese input method"
  homepage "https://dau.codefastlabs.com/"

  livecheck do
    url :url
    regex(/^v?(\d+(?:\.\d+)+(?:-beta\.\d+)?)$/i)
    strategy :github_releases do |json, regex|
      json.filter_map do |release|
        next if release["draft"]

        release["tag_name"]&.[](regex, 1)
      end
    end
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Dau.app"

  caveats <<~EOS
    `brew uninstall` removes only Dau.app. To remove the input method too, choose Uninstall… in Dấu first.
  EOS
end
