cask "apollo" do
  version "0.1.46"
  sha256 "5458a06282e661602ceaf398d212a5fee73acb6da9be9d33daa3b0e684419ff1"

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
