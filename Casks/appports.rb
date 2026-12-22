cask "appports" do
  version "2.7.1"
  sha256 "403e64d473e9bb603f95b53c50a77104980452765ae012df508301123101d521"

  url "https://github.com/wzh4869/AppPorts/releases/download/#{version}/AppPorts#{version}.dmg"
  name "AppPorts"
  desc "Move Mac apps and their data to external storage"
  homepage "https://github.com/wzh4869/AppPorts"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :monterey

  app "AppPorts.app"

  caveats <<~EOS
    AppPorts is distributed without Apple notarization. macOS may block the first launch.
    See the installation guidance at https://github.com/wzh4869/AppPorts#readme.
  EOS
end
