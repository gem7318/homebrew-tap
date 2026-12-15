cask "smallknock" do
  version "0.1.3"
  sha256 "e1c7104c0166054d40c5a976b7ea36df86a282299208a1455a467bf1b3681cac"

  url "https://github.com/gem7318/smallknock/releases/download/v#{version}/SmallKnock-#{version}.dmg"
  name "SmallKnock"
  desc "Menu bar app for answering Claude Code questions in one place"
  homepage "https://github.com/gem7318/smallknock"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sequoia

  app "SmallKnock.app"
  binary "#{appdir}/SmallKnock.app/Contents/MacOS/smallknock-cli", target: "smallknock"

  # Upgrades and reinstalls run these uninstall steps too. The hooks stay through those,
  # since the app comes back at the same path; only a real uninstall takes them out.
  uninstall quit:   "com.mgemlabs.smallknock",
            script: {
              executable:   "/bin/sh",
              args:         ["-c", <<~SH, "sh", "#{appdir}/SmallKnock.app/Contents/MacOS/smallknock-cli"],
                pid=$PPID
                while [ "${pid:-1}" -gt 1 ]; do
                  case "$(ps -o command= -p "$pid")" in
                    *brew.rb*" upgrade"|*brew.rb*" upgrade "*|*brew.rb*" reinstall"|*brew.rb*" reinstall "*) exit 0 ;;
                  esac
                  pid=$(ps -o ppid= -p "$pid" | tr -d " ")
                done
                exec "$1" hooks remove
              SH
              must_succeed: false,
            }

  zap trash: [
    "~/Library/Application Support/Smallknock",
    "~/Library/Preferences/com.mgemlabs.smallknock.plist",
  ]

  caveats <<~EOS
    To connect SmallKnock to Claude Code, run:
      smallknock hooks install
  EOS
end
