# Written by marksamuelku/keetra's release workflow on every release, from .github/keetra.rb
# there: an edit made here is overwritten. The workflow fills in version and sha256.
cask "keetra" do
  version "0.1.4"
  sha256 "f3b567d802df905981772782a039a833c1267bb94ed4761338224504b0d32d8f"

  url "https://github.com/marksamuelku/keetra/releases/download/v#{version}/Keetra-#{version}.zip"
  name "Keetra"
  desc "Records voice, screenshots and notes as Markdown for coding agents"
  homepage "https://github.com/marksamuelku/keetra"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Keetra.app"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Keetra.app"],
                          writable_paths: ["Keetra.app"], writable_base: :appdir
  end
end
