cask "apollo" do
  version "0.1.76"
  sha256 "b134d3599977e1840decb3998fd8f8881a4c4eb1d4065a10306d3c11881a22f2"

  url "https://github.com/jeph/apollo/releases/download/v#{version}/apollo-v#{version}-macos-universal.dmg"
  name "Apollo"
  desc "Encrypted chat client for Hermes Agent"
  homepage "https://github.com/jeph/apollo"

  auto_updates true
  depends_on macos: :monterey

  app "Apollo.app"

  uninstall quit: "io.jeph.apollo"

  zap trash: "~/Library/Containers/io.jeph.apollo"
end
