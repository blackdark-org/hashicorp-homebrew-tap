require_relative "../lib/hashicorp_mirror"

class VaultEnterprise < Formula
  desc "Vault Enterprise"
  homepage "https://www.vaultproject.io"
  version "2.2.3+ent"

  if OS.mac? && Hardware::CPU.intel?
    url "#{HashicorpMirror.url}/vault/#{version}/vault_#{version}_darwin_amd64.zip"
    sha256 "9bcd8a6a1cff16d09a0acca725010660a844e8c4ef3474f2a0477be2b33c75f9"
  end

  if OS.mac? && Hardware::CPU.arm?
    url "#{HashicorpMirror.url}/vault/#{version}/vault_#{version}_darwin_arm64.zip"
    sha256 "31254a9b1b5cb3834728c679f0ad654925408afc00343006d7e2ad5f8e3bdd00"
  end

  if OS.linux? && Hardware::CPU.intel?
    url "#{HashicorpMirror.url}/vault/#{version}/vault_#{version}_linux_amd64.zip"
    sha256 "e8402b523975b0671d4d183a65a9e6cd46a108cfe05cbf43a24a0c7b39abf33d"
  end

  if OS.linux? && Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
    url "#{HashicorpMirror.url}/vault/#{version}/vault_#{version}_linux_arm64.zip"
    sha256 "d158a421836e2ad87fa432928f378e0848777d6d9b3f15da10431501263dc637"
  end

  conflicts_with "vault-enterprise"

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
