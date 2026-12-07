require_relative "../lib/hashicorp_mirror"

class Consul < Formula
  desc "Consul"
  homepage "https://www.consul.io"
  version "2.1.1"

  if OS.mac? && Hardware::CPU.intel?
    url "#{HashicorpMirror.url}/consul/#{version}/consul_#{version}_darwin_amd64.zip"
    sha256 "35cc5605dfa97e796b6195944b0be1f7b39571a9b89f5159b36224a50d33c25e"
  end

  if OS.mac? && Hardware::CPU.arm?
    url "#{HashicorpMirror.url}/consul/#{version}/consul_#{version}_darwin_arm64.zip"
    sha256 "f8ab4b38edbabb4fe789491e007711122d47a4ef3c60f81cf1d82f3ce071bad2"
  end

  if OS.linux? && Hardware::CPU.intel?
    url "#{HashicorpMirror.url}/consul/#{version}/consul_#{version}_linux_amd64.zip"
    sha256 "af7da1643d57c7283c6c87a38de587a29ee81d2e6d96596e5afd3234e5d5be60"
  end

  if OS.linux? && Hardware::CPU.arm? && !Hardware::CPU.is_64_bit?
    url "#{HashicorpMirror.url}/consul/#{version}/consul_#{version}_linux_arm.zip"
    sha256 "50d5c74e17a3ebd1994f346a4039cccdab46b80b6d7ac31975c9e82afa219281"
  end

  if OS.linux? && Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
    url "#{HashicorpMirror.url}/consul/#{version}/consul_#{version}_linux_arm64.zip"
    sha256 "9cd72f44d1bbaad083f84f2cb99fa96d00bc53bfc8a84c45b5b963a776a2ef56"
  end

  conflicts_with "consul"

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
