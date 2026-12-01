# RENDERED by devbin's formula built-in from the template below, for the tag
# below and the commit it names: edit the template, not this file, which the
# next render replaces.
#   template  packaging/homebrew/intent-app.rb
#   tag       v3.6.1
#   commit    3676cce9ba02447558cbd0bdffd352ede4d34c5b
cask "intent-app" do
  version "3.6.1"
  sha256 "83dd1032a15ab7162a3eddcf05f54ed09261b3be0bdf49e6ab1aeed6e962ac6f"

  url "https://github.com/matthewsinclair/intent/releases/download/v#{version}/Intent.app.zip"
  name "Intent"
  desc "Menubar app for Intent's steel thread process"
  homepage "https://github.com/matthewsinclair/intent"

  depends_on formula: "matthewsinclair/intent/intent"
  depends_on macos: :tahoe

  app "Intent.app"
end
