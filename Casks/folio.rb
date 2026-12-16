cask "folio" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.4.3"
  sha256 arm:   "6ad223f751873e3db7a5831ced6683e2819cb68857b10fb89517f70d9db4b54a",
         intel: "ddba4f2dd75e4b61fe5208bdad745fce631855c56cf2049045104e67e81e97fb"

  url "https://folio.frommybalcony.com/downloads/v#{version}/Folio_#{version}_darwin-#{arch}.app.tar.gz"
  name "Folio"
  desc "Presentations and local AI-assisted editing"
  homepage "https://folio.frommybalcony.com/"

  livecheck do
    url "https://github.com/kaushal07wick/folio-releases/releases/latest"
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :monterey

  app "Folio.app"

  uninstall quit: "studio.folio.app"
end
