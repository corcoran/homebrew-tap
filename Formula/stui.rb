class Stui < Formula
  desc "Syncthing TUI for file and folder management"
  homepage "https://github.com/corcoran/stui"
  version "0.16.3"

  on_macos do
    on_arm do
      url "https://github.com/corcoran/stui/releases/download/v#{version}/stui-macos-arm64.tar.gz"
      sha256 "96b701e4205b2c393e3189f902a8bd14ac916d1868a8ec1b5055a67973b2e3c6"
    end
    on_intel do
      url "https://github.com/corcoran/stui/releases/download/v#{version}/stui-macos-intel.tar.gz"
      sha256 "3c2dcb8e82cfc88692a2f0d9f6822a312f39405c372901bc4f53edc437dd0e0a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/corcoran/stui/releases/download/v#{version}/stui-linux-aarch64.tar.gz"
      sha256 "6e265c0fbde0a7c440eaa6c454b926a4f5130254a4a870d4f0fea9c6bc08ab2e"
    end
    on_intel do
      url "https://github.com/corcoran/stui/releases/download/v#{version}/stui-linux-x86_64.tar.gz"
      sha256 "d06f447e363833bb0d95b6f46f9bb68e5e0772d7a1803e10dd91d3df64b3b55e"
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
