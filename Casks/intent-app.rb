# RENDERED by devbin's formula built-in from the template below, for the tag
# below and the commit it names: edit the template, not this file, which the
# next render replaces.
#   template  packaging/homebrew/intent-app.rb
#   tag       v3.6.3
#   commit    3b8c2cf89e656a20cc91b31a9ea5768ace9bcc1a
cask "intent-app" do
  version "3.6.3"
  sha256 "9251daff7a9c382a3489b81ebfbdf417bf5d60991e6f71569c65f0d958204748"

  url "https://github.com/matthewsinclair/intent/releases/download/v#{version}/Intent.app.zip"
  name "Intent"
  desc "Menubar app for Intent's steel thread process"
  homepage "https://builtwithintent.dev/"

  depends_on formula: "matthewsinclair/intent/intent"
  depends_on macos: :tahoe

  app "Intent.app"
end
