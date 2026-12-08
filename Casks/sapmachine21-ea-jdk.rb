cask "sapmachine21-ea-jdk" do
  version "21.0.14,5"
  arch arm: "aarch64", intel: "x64"
  sha256 arm:   "fb1f68bf326f02afbf12649fb14a3c22a53b211777133b19d87af704994ba694",
         intel: "efa32c5cda034102bbeb6f9ca5f6af56ba9b70439431abdbf2570e8b306ef26b"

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
