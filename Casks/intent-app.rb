# RENDERED by devbin's formula built-in from the template below, for the tag
# below and the commit it names: edit the template, not this file, which the
# next render replaces.
#   template  packaging/homebrew/intent-app.rb
#   tag       v3.8.0
#   commit    213844fdf01e0d73cb3edd2f35a53ea74cb6a137
cask "intent-app" do
  version "3.8.0"
  sha256 "d334360e01b665db6ce88dd47fcb2cb35c81ad4bab0bb1d3f548bedd0415729e"

  url "https://github.com/builtwith-intent/intent/releases/download/v#{version}/Intent.app.zip"
  name "Intent"
  desc "Menubar app for Intent"
  homepage "https://builtwithintent.dev/"

  depends_on formula: "builtwith-intent/intent/intent"
  depends_on macos: :tahoe

  app "Intent.app"
end
