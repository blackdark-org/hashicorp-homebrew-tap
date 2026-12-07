require_relative "../lib/hashicorp_mirror"

class VaultRadar < Formula
  desc "Vault Radar"
  homepage "https://developer.hashicorp.com/hcp/docs/vault-radar/cli"
  version "0.57.0"

  if OS.mac? && Hardware::CPU.intel?
    url "#{HashicorpMirror.url}/vault-radar/#{version}/vault-radar_#{version}_darwin_amd64.zip"
    sha256 "b03efa56d7c9e837106014871ef4360d37c2f82975c5f262bb0f292160469947"
  end

  if OS.mac? && Hardware::CPU.arm?
    url "#{HashicorpMirror.url}/vault-radar/#{version}/vault-radar_#{version}_darwin_arm64.zip"
    sha256 "865e73ce9a4469fc90e875fce8e81d6b25e600289cfc9eab978017fe7b4c803c"
  end

  if OS.linux? && Hardware::CPU.intel?
    url "#{HashicorpMirror.url}/vault-radar/#{version}/vault-radar_#{version}_linux_amd64.zip"
    sha256 "cee09979b6e6d09b22ea891c3dd722c50f2253d8552be28a26a5017e05f228b1"
  end

  if OS.linux? && Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
    url "#{HashicorpMirror.url}/vault-radar/#{version}/vault-radar_#{version}_linux_arm64.zip"
    sha256 "d9bb84a07b647174ffe78365b1b6992e89d600bd646691af00765a7347714798"
  end

  conflicts_with "vault-radar"

  def install
    bin.install "vault-radar"
  end

  test do
    system "#{bin}/vault-radar --version"
  end
end
