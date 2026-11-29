class Stui < Formula
  desc "Syncthing TUI for file and folder management"
  homepage "https://github.com/corcoran/stui"
  version "0.16.1"

  on_macos do
    on_arm do
      url "https://github.com/corcoran/stui/releases/download/v#{version}/stui-macos-arm64.tar.gz"
      sha256 "c3e17d5414eb4a639fd2bc29af201e13490863fdc529da07d8d48943e11ebba7"
    end
    on_intel do
      url "https://github.com/corcoran/stui/releases/download/v#{version}/stui-macos-intel.tar.gz"
      sha256 "554cf2b26e985f665e8eafb795aca6524ae017a7f0611340ef44aab1c38e588d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/corcoran/stui/releases/download/v#{version}/stui-linux-aarch64.tar.gz"
      sha256 "5c5577069ce4944c757878afa5a1ebd45c42f92c79960fd74446c766212b44aa"
    end
    on_intel do
      url "https://github.com/corcoran/stui/releases/download/v#{version}/stui-linux-x86_64.tar.gz"
      sha256 "e28423c16bf57920a0b80d001dcb13f6cff4612dea08d646ef1f61ac02283b44"
    end
  end

  def install
    bin.install "stui"
    pkgshare.install "config.yaml.example"
  end

  def caveats
    dir = OS.mac? ? "$HOME/Library/Application Support/stui" : "$HOME/.config/stui"
    note = <<~EOS
      stui reads its config from #{dir}/config.yaml. To start from the example:
        mkdir -p "#{dir}"
        cp #{opt_pkgshare}/config.yaml.example "#{dir}/config.yaml"
      Then set api_key and base_url.
    EOS
    note += "With XDG_CONFIG_HOME set, the folder is $XDG_CONFIG_HOME/stui.\n" if OS.linux?
    note
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/stui --version")
  end
end
