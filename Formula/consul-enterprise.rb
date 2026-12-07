require_relative "../lib/hashicorp_mirror"

class ConsulEnterprise < Formula
  desc "Consul Enterprise"
  homepage "https://www.consul.io"
  version "2.1.1+ent"

  if OS.mac? && Hardware::CPU.intel?
    url "#{HashicorpMirror.url}/consul/#{version}/consul_#{version}_darwin_amd64.zip"
    sha256 "30f30bad00d318dea33d0fc350cc055884d2680e5c228d0f4a967c99d4c0ca1c"
  end

  if OS.mac? && Hardware::CPU.arm?
    url "#{HashicorpMirror.url}/consul/#{version}/consul_#{version}_darwin_arm64.zip"
    sha256 "a01d4b0b3fd31d6dd7d400438f0246179877ab7a2f1309ea328d1f53cb285b8e"
  end

  if OS.linux? && Hardware::CPU.intel?
    url "#{HashicorpMirror.url}/consul/#{version}/consul_#{version}_linux_amd64.zip"
    sha256 "de9ae4ce2c87d85b1a856477fd5524c4433c3350450cf27000e4c91f2ef98d35"
  end

  if OS.linux? && Hardware::CPU.arm? && !Hardware::CPU.is_64_bit?
    url "#{HashicorpMirror.url}/consul/#{version}/consul_#{version}_linux_arm.zip"
    sha256 "55944a10acd2f4488c45c7c81b17c240bad086ad36cecda587176b74addfd471"
  end

  if OS.linux? && Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
    url "#{HashicorpMirror.url}/consul/#{version}/consul_#{version}_linux_arm64.zip"
    sha256 "d463655fa9202ef4bd3d519ffc3822d23d125260ccdd3a70fca01d83e4477511"
  end

  conflicts_with "consul-enterprise"

  def install
    bin.install "consul"

    # The binary completes itself when invoked with COMP_LINE set, rather than
    # emitting a script, so these mirror what -autocomplete-install writes to rc files.
    (bash_completion/"consul").write "complete -C #{opt_bin}/consul consul\n"
    (zsh_completion/"_consul").write <<~EOS
      #compdef consul
      local -a matches
      matches=( ${(f)"$(COMP_LINE="$words" COMP_POINT=$(( 1 + ${#${(j. .)words[1,CURRENT-1]}} + $#PREFIX )) #{opt_bin}/consul)"} )
      compadd -Q -S '' -a matches
    EOS
    (fish_completion/"consul.fish").write <<~EOS
      function __complete_consul
          set -lx COMP_LINE (commandline -cp)
          test -z (commandline -ct)
          and set COMP_LINE "$COMP_LINE "
          #{opt_bin}/consul
      end
      complete -f -c consul -a "(__complete_consul)"
    EOS
  end

  service do
    run [bin/"consul", "agent", "-dev", "-bind", "127.0.0.1"]
    keep_alive successful_exit: false
    working_dir var
    log_path var/"log/consul.log"
    error_log_path var/"log/consul.log"
  end

  test do
    system "#{bin}/consul --version"
  end
end
