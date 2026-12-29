cask "apollo" do
  version "0.1.79"
  sha256 "5d741bc8921fb07b77ea3cd91f08a42a822a3bc19cfd856b4aaf37a050539c5a"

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
