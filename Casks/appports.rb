cask "appports" do
  version "2.6.0"
  sha256 "8f23afcddd1b58f2f100cf0240034e026272b1e7ad852da5e077f74e44d03b0c"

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
