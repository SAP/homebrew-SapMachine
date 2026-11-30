cask "sapmachine21-ea-jdk" do
  version "21.0.14,4"
  arch arm: "aarch64", intel: "x64"
  sha256 arm:   "10d769fd62d31a1f51b7ffd6a118ef02d03890f66ff9ed3aba289acea7a6cd68",
         intel: "7ae28ef368e3644a44100ae6ae78ec9ef5c9e7886dbedcf3276dc7cedfa2e846"

  url "https://github.com/SAP/SapMachine/releases/download/sapmachine-#{version.before_comma}%2B#{version.after_comma}/sapmachine-jdk-#{version.before_comma}-ea.#{version.after_comma}_macos-#{arch}_bin.dmg"

  name "SapMachine OpenJDK Development Kit"
  desc "OpenJDK distribution from SAP"
  homepage "https://sapmachine.io/"

  # Check for latest version in SapMachine release data.
  livecheck do
    url "https://sap.github.io/SapMachine/assets/data/sapmachine-releases-latest.json"
    regex(/["']tag["']:\s*["']sapmachine[._-]v?(\d+(?:\.\d+)*)["']/i)
  end

  artifact "sapmachine-jdk-#{version.before_comma}.jdk", target: "/Library/Java/JavaVirtualMachines/sapmachine-#{version.major}-ea.jdk"
end
