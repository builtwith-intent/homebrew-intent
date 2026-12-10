# RENDERED by devbin's formula built-in from the template below, for the tag
# below and the commit it names: edit the template, not this file, which the
# next render replaces.
#   template  packaging/homebrew/intent-app.rb
#   tag       v3.7.1
#   commit    b377c9399650ab0485c5191559adfab37f2cffdf
cask "intent-app" do
  version "3.7.1"
  sha256 "27a218ea386d4bda462f5dd3d92d58e67d94e74ea0655505c4927b432a35d6bc"

  url "https://github.com/builtwith-intent/intent/releases/download/v#{version}/Intent.app.zip"
  name "Intent"
  desc "Menubar app for Intent"
  homepage "https://builtwithintent.dev/"

  depends_on formula: "builtwith-intent/intent/intent"
  depends_on macos: :tahoe

  app "Intent.app"
end
