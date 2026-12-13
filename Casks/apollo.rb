cask "apollo" do
  version "0.1.6"
  sha256 "f2eb631491a55b83372c36ae7a02bdfed63478c0aeeb0c7b174a7a94abd6fd4a"

  url "https://github.com/jeph/apollo/releases/download/v#{version}/apollo-v#{version}-macos-universal.dmg"
  name "Apollo"
  desc "Encrypted chat client for Hermes Agent"
  homepage "https://github.com/jeph/apollo"

  depends_on macos: ">= :monterey"

  app "Apollo.app"

  uninstall quit: "io.jeph.apollo"

  zap trash: [
    "~/Library/Containers/io.jeph.apollo",
    "~/Library/Preferences/io.jeph.apollo.plist",
  ]
end
