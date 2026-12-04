# RENDERED by devbin's formula built-in from the template below, for the tag
# below and the commit it names: edit the template, not this file, which the
# next render replaces.
#   template  packaging/homebrew/intent-app.rb
#   tag       v3.6.2
#   commit    f929cb3d47284600d330be2a73853878d747ac1d
cask "intent-app" do
  version "3.6.2"
  sha256 "84f1d5982d5a7595d7cd421cd1105bb4ab5e0dca4aaaf272974c0504078aea83"

  url "https://github.com/matthewsinclair/intent/releases/download/v#{version}/Intent.app.zip"
  name "Intent"
  desc "Menubar app for Intent's steel thread process"
  homepage "https://github.com/matthewsinclair/intent"

  depends_on formula: "matthewsinclair/intent/intent"
  depends_on macos: :tahoe

  app "Intent.app"
end
