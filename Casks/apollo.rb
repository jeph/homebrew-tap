cask "apollo" do
  version "0.1.84"
  sha256 "185b94a7de5d8127b74329d9702774bac376b764a14e85d2daddafb4c3fe0997"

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
