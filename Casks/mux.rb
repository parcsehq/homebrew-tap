cask "mux" do
  version "1.5.0"
  sha256 "8e8332db3ffeae730b476c024155b0fdeecf017736226228d509743cbf3efb4a"

  url "https://releases.parcse.com/mux/#{version}/Mux-#{version}.dmg"
  name "Mux"
  desc "Automatic priority-based switching between Wi-Fi and Ethernet"
  homepage "https://parcse.com/mux"

  livecheck do
    url "https://releases.parcse.com/mux/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Mux.app"

  zap trash: [
    "~/Library/Application Support/com.parcse.mux",
    "~/Library/Caches/com.parcse.mux",
    "~/Library/HTTPStorages/com.parcse.mux",
    "~/Library/Preferences/com.parcse.mux.plist",
    "~/Library/WebKit/com.parcse.mux",
  ]
end
