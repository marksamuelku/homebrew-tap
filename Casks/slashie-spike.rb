cask "slashie-spike" do
  version "0.0.1"
  sha256 "838d28f7b8fbcd9e2b220d7f2ad395404eb1ab99c666d30eeca29fa94ecd884b"

  url "https://github.com/marksamuelku/homebrew-tap/releases/download/spike-#{version}/SlashieSpike-#{version}.zip"
  name "SlashieSpike"
  desc "Throwaway distribution spike for marksamuelku/slashie#4"
  homepage "https://github.com/marksamuelku/slashie"

  app "SlashieSpike.app"

  postflight do
    system_command "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "#{appdir}/SlashieSpike.app"]
  end
end
