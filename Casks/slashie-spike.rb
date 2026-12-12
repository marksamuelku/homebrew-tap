cask "slashie-spike" do
  version "0.0.1"
  sha256 "1d884c2891d583a765e435735972c8894cf2a13452ed0655d7cd664d5d7013ed"

  url "https://github.com/marksamuelku/homebrew-tap/releases/download/spike/SlashieSpike-#{version}.zip"
  name "SlashieSpike"
  desc "Throwaway distribution spike for marksamuelku/slashie#4"
  homepage "https://github.com/marksamuelku/slashie"

  app "SlashieSpike.app"
end
