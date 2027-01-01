require_relative "../lib/hashicorp_mirror"

class Vault < Formula
  desc "Vault"
  homepage "https://www.vaultproject.io"
  version "2.2.3"

  if OS.mac? && Hardware::CPU.intel?
    url "#{HashicorpMirror.url}/vault/#{version}/vault_#{version}_darwin_amd64.zip"
    sha256 "6325de220c11acb339bf45d314e03b40cd4aaf3dd9a7cbe1892e6fc439ec85da"
  end

  if OS.mac? && Hardware::CPU.arm?
    url "#{HashicorpMirror.url}/vault/#{version}/vault_#{version}_darwin_arm64.zip"
    sha256 "445baece1ce189f415bddfd266b69698163ed8aa7168a530d6d20bf4ebf8fffe"
  end

  if OS.linux? && Hardware::CPU.intel?
    url "#{HashicorpMirror.url}/vault/#{version}/vault_#{version}_linux_amd64.zip"
    sha256 "20510e55f84c231b78d216539fa0fc8e0116ce1e67ddd6b0f6d57eb730fc3216"
  end

  if OS.linux? && Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
    url "#{HashicorpMirror.url}/vault/#{version}/vault_#{version}_linux_arm64.zip"
    sha256 "1bb6a68dfd5fb237048c5214efd47456b91ab77783cadcf6e7f71495b5ed5eef"
  end

  conflicts_with "vault"

  def install
    bin.install "vault"

    # The binary completes itself when invoked with COMP_LINE set, rather than
    # emitting a script, so these mirror what -autocomplete-install writes to rc files.
    (bash_completion/"vault").write "complete -C #{opt_bin}/vault vault\n"
    (zsh_completion/"_vault").write <<~EOS
      #compdef vault
      local -a matches
      matches=( ${(f)"$(COMP_LINE="$words" COMP_POINT=$(( 1 + ${#${(j. .)words[1,CURRENT-1]}} + $#PREFIX )) #{opt_bin}/vault)"} )
      compadd -Q -S '' -a matches
    EOS
    (fish_completion/"vault.fish").write <<~EOS
      function __complete_vault
          set -lx COMP_LINE (commandline -cp)
          test -z (commandline -ct)
          and set COMP_LINE "$COMP_LINE "
          #{opt_bin}/vault
      end
      complete -f -c vault -a "(__complete_vault)"
    EOS
  end

  service do
    run [bin/"vault", "server", "-dev"]
    keep_alive successful_exit: false
    working_dir var
    log_path var/"log/vault.log"
    error_log_path var/"log/vault.log"
  end

  test do
    system "#{bin}/vault --version"
  end
end
