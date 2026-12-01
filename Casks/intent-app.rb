# RENDERED by devbin's formula built-in from the template below, for the tag
# below and the commit it names: edit the template, not this file, which the
# next render replaces.
#   template  packaging/homebrew/intent-app.rb
#   tag       v3.6.0
#   commit    9d8335482afabddf124b4587703c5cafd9a8e209
cask "intent-app" do
  version "3.6.0"
  sha256 "73fe50e5aba022f6c075e21f136f18eb87fe9f9e98fd4d2f23dd53205533b0ba"

  url "https://github.com/matthewsinclair/intent/releases/download/v#{version}/Intent.app.zip"
  name "Intent"
  desc "Menubar app for Intent's steel thread process"
  homepage "https://github.com/matthewsinclair/intent"

  depends_on formula: "matthewsinclair/intent/intent"
  depends_on macos: :tahoe

  app "Intent.app"
end
