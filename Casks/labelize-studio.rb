cask "labelize-studio" do
  arch arm: "arm64", intel: "x86_64"

  version "0.6.1"
  sha256 arm:   "f44db002f1f5d176064a4073635f3673e388b4f04b3febb7a19fcdab7f32222f",
         intel: "15078a7ba154e5c6fe4fce2f013bcead1ae8e83de86e798a2b7b5083580e6171"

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
