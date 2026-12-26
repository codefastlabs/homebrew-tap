cask "dau" do
  version "0.1.0-beta.7"
  sha256 "5a71506d21f907e901fdd5fb5c7f04389e8e47f28f6b7fcfdc0d68869a9591c9"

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
