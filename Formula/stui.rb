class Stui < Formula
  desc "Syncthing TUI for file and folder management"
  homepage "https://github.com/corcoran/stui"
  version "0.16.2"

  on_macos do
    on_arm do
      url "https://github.com/corcoran/stui/releases/download/v#{version}/stui-macos-arm64.tar.gz"
      sha256 "4409eddc60bfbd8f6a79b93ff9b48182e3b4fff4cb9f8a6857ca884f130e3ed5"
    end
    on_intel do
      url "https://github.com/corcoran/stui/releases/download/v#{version}/stui-macos-intel.tar.gz"
      sha256 "d3dfdf6fe8ca6ecc4c756223add4c27db50f6732a57cb1bfd74f99d13252cfeb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/corcoran/stui/releases/download/v#{version}/stui-linux-aarch64.tar.gz"
      sha256 "e20c161c2f44c9dfd343fefdab4ebaa1e50f6df3b9aa736ceda4b49e55278564"
    end
    on_intel do
      url "https://github.com/corcoran/stui/releases/download/v#{version}/stui-linux-x86_64.tar.gz"
      sha256 "dba198cae9dfdfa484b601bab3a4ee9e8d4686e037f0c398235b9ecaed136f33"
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
