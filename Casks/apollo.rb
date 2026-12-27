cask "apollo" do
  version "0.1.72"
  sha256 "34e132e37f362a193e32d86cb4b415517dfbb2a1c04c2ffb878a42412a8bb14d"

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
