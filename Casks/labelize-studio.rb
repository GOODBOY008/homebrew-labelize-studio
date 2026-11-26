cask "labelize-studio" do
  arch arm: "arm64", intel: "x86_64"

  version "0.6.0"
  sha256 arm:   "5570b2ada693f635bffce9760431d3dc69d1b70208ac023ec3aa2eeed7bcad03",
         intel: "eddb1b7ccded51ac62784c3dadd9260f818685c92cc15d6e05019f3fe5972487"

  url "https://github.com/GOODBOY008/labelize-studio/releases/download/v#{version}/LabelizeStudio-#{version}-macos-#{arch}-release.pkg"
  name "Labelize Studio"
  desc "Label designer and virtual printer with PDF and PNG output"
  homepage "https://github.com/GOODBOY008/labelize-studio"

  depends_on macos: :ventura

  pkg "LabelizeStudio-#{version}-macos-#{arch}-release.pkg"

  uninstall quit:    "com.labelize.printer",
            pkgutil: "^com\\.labelize\\.printer$"

  caveats "Open Labelize Studio once after installation. Existing Labelize Printer queues and user data are retained."
end
