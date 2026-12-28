cask "farshelf" do
  version "1.0.2"
  sha256 "4ddb94ae056214566259f06793859684f10d771254cd4227471443413ddb68b5"

  url "https://github.com/coshe/farshelf/releases/download/macos-v#{version}/FarShelf-#{version}-universal.dmg"
  name "FarShelf"
  desc "Native macOS Finder cloud drive for Azure Blob Storage and Amazon S3"
  homepage "https://farshelf.hayworth.dev"

  livecheck do
    url :url
    regex(/^macos-v?(\d+(?:\.\d+)+)$/i)
    strategy :github_releases
  end

  depends_on macos: :sonoma

  app "FarShelf.app"

  uninstall quit: "io.github.coshe.farshelf.macos"

  zap trash: [
    "~/Library/Application Scripts/*.io.github.coshe.farshelf.macos",
    "~/Library/Application Scripts/io.github.coshe.farshelf.macos*",
    "~/Library/Containers/io.github.coshe.farshelf.macos*",
    "~/Library/Group Containers/*.io.github.coshe.farshelf.macos",
    "~/Library/Preferences/io.github.coshe.farshelf.macos.plist",
    "~/Library/Saved Application State/io.github.coshe.farshelf.macos.savedState",
  ]
end
