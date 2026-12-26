cask "apollo" do
  version "0.1.56"
  sha256 "73d2a969349a5a38ffe7d8300a8eafd2a8b6b0daaaaa6a3cff1474dadd8af542"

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
