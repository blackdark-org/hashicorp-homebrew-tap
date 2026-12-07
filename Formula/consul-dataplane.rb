require_relative "../lib/hashicorp_mirror"

class ConsulDataplane < Formula
  desc "Consul Dataplane"
  homepage "https://github.com/hashicorp/consul-dataplane"
  version "2.1.1"

  if OS.mac? && Hardware::CPU.intel?
    url "#{HashicorpMirror.url}/consul-dataplane/#{version}/consul-dataplane_#{version}_darwin_amd64.zip"
    sha256 "655fa2555908ce6c2e336ecdfc2d8ce07e5e8603a1330b14d09fcf0fc704062a"
  end

  if OS.mac? && Hardware::CPU.arm?
    url "#{HashicorpMirror.url}/consul-dataplane/#{version}/consul-dataplane_#{version}_darwin_arm64.zip"
    sha256 "789f97be0912cdc409ccf61f8dc0b6c61d62d111d7c4b90340912e97fdb5e2fc"
  end

  if OS.linux? && Hardware::CPU.intel?
    url "#{HashicorpMirror.url}/consul-dataplane/#{version}/consul-dataplane_#{version}_linux_amd64.zip"
    sha256 "8a08bf2499cac336580fc9e635b3675101c109b8fdf44b918f1ffde326a88ecf"
  end

  if OS.linux? && Hardware::CPU.arm? && !Hardware::CPU.is_64_bit?
    url "#{HashicorpMirror.url}/consul-dataplane/#{version}/consul-dataplane_#{version}_linux_arm.zip"
    sha256 "242dd8901d9d7ea897cc0eb2f7174d99376f697a1c385fc081acce1e8c1363f4"
  end

  if OS.linux? && Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
    url "#{HashicorpMirror.url}/consul-dataplane/#{version}/consul-dataplane_#{version}_linux_arm64.zip"
    sha256 "36147c39b37f916b00951c166e80515cf455964cbc233afa50ad159bbfc1b654"
  end
  
  depends_on "envoy" => :recommended

  conflicts_with "consul-dataplane"

  def install
    bin.install "consul-dataplane"
  end

  test do
    system "#{bin}/consul-dataplane --version"
  end
end
