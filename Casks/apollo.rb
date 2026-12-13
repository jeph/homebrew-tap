cask "apollo" do
  version "0.1.12"
  sha256 "7321ed85f684e131c79c4e52d055672f76dd0148107e91c5131eb845815a85a6"

  url "https://github.com/jeph/apollo/releases/download/v#{version}/apollo-v#{version}-macos-universal.dmg"
  name "Apollo"
  desc "Encrypted chat client for Hermes Agent"
  homepage "https://github.com/jeph/apollo"

  depends_on macos: :monterey

  app "Apollo.app"

  uninstall quit: "io.jeph.apollo"

  zap trash: [
    "~/Library/Containers/io.jeph.apollo",
    "~/Library/Preferences/io.jeph.apollo.plist",
  ]
end
