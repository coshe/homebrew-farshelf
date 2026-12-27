cask "farshelf" do
  version "1.0.1"
  sha256 "fb59bf5e03267aa7b66c738846b49e61feb637e23730f0dbc3fbd3fac0f055cb"

  url "https://github.com/coshe/farshelf/releases/download/macos-v#{version}/FarShelf-#{version}-universal.dmg"
  name "FarShelf"
  desc "Native macOS Finder cloud drive for Azure Blob Storage and Amazon S3"
  homepage "https://farshelf.hayworth.dev"

  livecheck do
    url :url
    regex(/^macos-v?(\d+(?:\.\d+)+)$/i)
    strategy :github_releases
  end

  depends_on macos: ">= :sonoma"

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
