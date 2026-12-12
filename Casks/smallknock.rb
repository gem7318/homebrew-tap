cask "smallknock" do
  version "0.1.2"
  sha256 "e5e16fa3016e3df21171a7d511c183d4473f25f6d2882a22a29b2f6ac43eb2a7"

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

  uninstall quit:   "com.mgemlabs.smallknock",
            script: {
              executable:   "#{appdir}/SmallKnock.app/Contents/MacOS/smallknock-cli",
              args:         ["hooks", "remove"],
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
