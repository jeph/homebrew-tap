cask "gr-photo" do
  version "0.0.29"
  sha256 "c3c6e42196832e999052927f20f162eb7340f2c6d3faba1d50b1f53a3502c7cf"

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
