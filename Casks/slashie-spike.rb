cask "slashie-spike" do
  version "0.0.2"
  sha256 "d3b99011226b16a01a41d92af334c7082ece388205c63abb467638dd57d99ecc"

  url "https://github.com/marksamuelku/homebrew-tap/releases/download/spike/SlashieSpike-#{version}.zip"
  name "SlashieSpike"
  desc "Throwaway distribution spike for marksamuelku/slashie#4"
  homepage "https://github.com/marksamuelku/slashie"

  app "SlashieSpike.app"
end
