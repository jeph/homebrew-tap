cask "apollo" do
  version "0.1.23"
  sha256 "dc0b77f3dbc6652372b467421da8ccaf89bf079d395ade290dbd46a63a8e9e4b"

  url "https://github.com/jeph/apollo/releases/download/v#{version}/apollo-v#{version}-macos-universal.dmg"
  name "Apollo"
  desc "Encrypted chat client for Hermes Agent"
  homepage "https://github.com/jeph/apollo"

  auto_updates true
  depends_on macos: :monterey

  app "Apollo.app"

  uninstall quit: "io.jeph.apollo"

  zap trash: [
    "~/Library/Containers/io.jeph.apollo",
    "~/Library/Preferences/io.jeph.apollo.plist",
  ]
end
