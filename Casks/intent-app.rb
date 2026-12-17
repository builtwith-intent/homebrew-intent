# RENDERED by devbin's formula built-in from the template below, for the tag
# below and the commit it names: edit the template, not this file, which the
# next render replaces.
#   template  packaging/homebrew/intent-app.rb
#   tag       v3.7.2
#   commit    f50cd5882b3823f25365bc72fc861e7a75408abe
cask "intent-app" do
  version "3.7.2"
  sha256 "1e84087209c0a10d11b0bc0a8e6f99bc9cb01325249ecd6b0b0d1292a08e3dbe"

  url "https://github.com/builtwith-intent/intent/releases/download/v#{version}/Intent.app.zip"
  name "Intent"
  desc "Menubar app for Intent"
  homepage "https://builtwithintent.dev/"

  depends_on formula: "builtwith-intent/intent/intent"
  depends_on macos: :tahoe

  app "Intent.app"
end
