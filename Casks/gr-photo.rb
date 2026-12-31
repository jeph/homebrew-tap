cask "gr-photo" do
  version "0.0.27"
  sha256 "23c66aef78046e9b923f52d8168cd1ae6ac01d46f320017f3ad7e17474a8909d"

  url "https://github.com/jeph/gr-photo/releases/download/v#{version}/gr-photo-v#{version}.dmg"
  name "GR Photo"
  desc "Companion for Ricoh GR cameras"
  homepage "https://github.com/jeph/gr-photo"

  auto_updates true
  depends_on macos: :sonoma

  app "GR Photo.app"

  uninstall quit: "io.jeph.grphoto"

  zap trash: [
    "~/Library/Application Support/io.jeph.grphoto",
    "~/Library/Caches/io.jeph.grphoto",
    "~/Library/HTTPStorages/io.jeph.grphoto",
    "~/Library/Preferences/io.jeph.grphoto.plist",
    "~/Library/Saved Application State/io.jeph.grphoto.savedState",
  ]
end
