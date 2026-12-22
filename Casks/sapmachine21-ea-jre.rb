cask "sapmachine21-ea-jre" do
  version "21.0.14,6"
  arch arm: "aarch64", intel: "x64"
  sha256 arm:   "94728374ced0bdc5cabe52a227c5fc365eb33d621a71083516547e5fa71eca5f",
         intel: "0ef3bd263b146f69f3d17d9d3ef4f2296a9304ffa828d9822844727c57aa328f"

  url "https://github.com/SAP/SapMachine/releases/download/sapmachine-#{version.before_comma}%2B#{version.after_comma}/sapmachine-jre-#{version.before_comma}-ea.#{version.after_comma}_macos-#{arch}_bin.dmg"

  name "SapMachine OpenJDK Development Kit"
  desc "OpenJDK distribution from SAP"
  homepage "https://sapmachine.io/"

  # Check for latest version in SapMachine release data.
  livecheck do
    url "https://sap.github.io/SapMachine/assets/data/sapmachine-releases-latest.json"
    regex(/["']tag["']:\s*["']sapmachine[._-]v?(\d+(?:\.\d+)*)["']/i)
  end

  artifact "sapmachine-jre-#{version.before_comma}.jre", target: "/Library/Java/JavaVirtualMachines/sapmachine-#{version.major}-ea.jre"
end
