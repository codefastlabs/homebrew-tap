cask "dau" do
  version "0.1.0-beta.3"
  sha256 "813a269dd5d20b47ca3264783fda337de8f075d06e073061a136495754427d3d"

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
    Dấu is signed with a free Apple Developer account and is not notarized by Apple, so macOS Gatekeeper blocks it the first time you open it. To allow it once:

      1. Open Dấu from Applications. macOS shows “Dấu” Not Opened: click Done.
      2. Open System Settings › Privacy & Security. Under Security, next to the line “Dấu” was blocked to protect your Mac, click Open Anyway.
      3. In Open “Dấu”?, click Open Anyway, then confirm with Touch ID or an administrator’s name and password.

    When a new build is out, Dấu tells you and asks before installing it.

    `brew uninstall` removes only Dau.app. To remove the input method too, choose Uninstall… in Dấu first.
  EOS
end
