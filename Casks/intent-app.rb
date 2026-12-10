# RENDERED by devbin's formula built-in from the template below, for the tag
# below and the commit it names: edit the template, not this file, which the
# next render replaces.
#   template  packaging/homebrew/intent-app.rb
#   tag       v3.7.0
#   commit    00d7b75bd5cd248dfcbf5e22f3393769c742af4f
cask "intent-app" do
  version "3.7.0"
  sha256 "9bc01e1a6fcab38431bcd17c1103a2503f65897c17cbf5c27310da76b5ce382c"

  url "https://github.com/builtwith-intent/intent/releases/download/v#{version}/Intent.app.zip"
  name "Intent"
  desc "Menubar app for Intent's steel thread process"
  homepage "https://builtwithintent.dev/"

  depends_on formula: "builtwith-intent/intent/intent"
  depends_on macos: :tahoe

  app "Intent.app"
end
