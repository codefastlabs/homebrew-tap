cask "dau" do
  version "0.0.1-beta.2"
  sha256 "149169cda2059fed41b2fe2abc0fae0ec927d1e68fef3f3c4a7fd3c1da9a2051"

  url "https://github.com/codefastlabs/dau/releases/download/v#{version}/Dau-#{version}.dmg"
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
    This build is signed with a free Apple Developer account and is not notarized by Apple, so macOS Gatekeeper blocks it the first time you open it. To allow it once:

      1. Open Dấu from Applications. macOS shows “Dấu” Not Opened: click Done.
      2. Open System Settings › Privacy & Security. Under Security, next to “Dấu” was blocked to protect your Mac., click Open Anyway.
      3. In Open “Dấu”?, click Open Anyway, then confirm with Touch ID or your password.

    Dấu updates itself from inside the app.

    `brew uninstall` removes only Dau.app. To remove the input method too, choose Uninstall… in Dấu first.
  EOS
end
