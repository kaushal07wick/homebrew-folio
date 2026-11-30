cask "folio" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.4.2"
  sha256 arm:   "43e1d2198081a3bcbfc54cb8fecce61f5cba67175277d2df1162e411d98a9cd6",
         intel: "29a7e7927bfebdb6c23bc908fedc097ba7608df5b0eaf30cc42f1fd1a75dd0bf"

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
