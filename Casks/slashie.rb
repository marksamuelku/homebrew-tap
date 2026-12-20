# Written by marksamuelku/slashie's release workflow on every release, from .github/slashie.rb
# there: an edit made here is overwritten. The workflow fills in version and sha256.
cask "slashie" do
  version "0.1.3"
  sha256 "ff1c643ba92bc8f9416c0f7ee0d9224aa03559a59c7d56aa6990363f0fcca8e0"

  url "https://github.com/marksamuelku/slashie/releases/download/v#{version}/Slashie-#{version}.zip"
  name "Slashie"
  desc "Opens each job's apps, browser profile and tabs in one click"
  homepage "https://github.com/marksamuelku/slashie"

  auto_updates true
  depends_on macos: :sequoia

  app "Slashie.app"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Slashie.app"],
                          writable_paths: ["Slashie.app"], writable_base: :appdir
  end
end
