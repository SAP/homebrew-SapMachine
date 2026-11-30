cask "sapmachine21-ea-jre" do
  version "21.0.14,4"
  arch arm: "aarch64", intel: "x64"
  sha256 arm:   "c13621cdf8a3574c1bc07229ced34eb35d855e28a086180da23e95e94bb36f64",
         intel: "0c0b8b4450a369d5475108629ad71ade87e69807c93a31fa83d4d7ad2c33f57a"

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
