cask "apollo" do
  version "0.1.64"
  sha256 "274a52e030b2a46c0335116419382a744e4a75d96be7ba6d5dd0634fdf7c8a51"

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
