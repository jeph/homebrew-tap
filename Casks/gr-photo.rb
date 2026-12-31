cask "gr-photo" do
  version "0.0.28"
  sha256 "e307e76ad7e7d54532c1f8b5ea79c86e60287886572f9a212f7700b002e13a3d"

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
