cask "apollo" do
  version "0.1.83"
  sha256 "6e204598e89e4a62d5842f9c88e386f87059c0e3a377d9e470e0170e2970f02d"

  url "https://github.com/jeph/apollo/releases/download/v#{version}/apollo-v#{version}-macos-arm64.dmg"
  name "Apollo"
  desc "Encrypted chat client for Hermes Agent"
  homepage "https://github.com/jeph/apollo"

  auto_updates true
  depends_on macos: :golden_gate

  app "Apollo.app"

  uninstall quit: "io.jeph.apollo"

  zap trash: "~/Library/Containers/io.jeph.apollo"
end
