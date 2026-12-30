cask "apollo" do
  version "0.1.82"
  sha256 "22d3498e90e8c568266b568fe809dfce11fcc3bad684e3466c4758f627b7b3c2"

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
