class Airbud < Formula
  desc "Airflow TUI to view, trigger and clear DAGs and manage variables and connections"
  homepage "https://github.com/corcoran/airbud"
  version "0.2.2"

  on_macos do
    on_arm do
      url "https://github.com/corcoran/airbud/releases/download/v#{version}/airbud-macos-arm64.tar.gz"
      sha256 "2a487379a77d7929b974a965bfacde5650c0608408e2303e3675f5e588949bb8"
    end
    on_intel do
      url "https://github.com/corcoran/airbud/releases/download/v#{version}/airbud-macos-intel.tar.gz"
      sha256 "6cb95fc7b43bd68cc0bbcad905d30de034aa0da95c57b117c8097fd74d1a59ea"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/corcoran/airbud/releases/download/v#{version}/airbud-linux-aarch64.tar.gz"
      sha256 "46e137bd50bc18b141e164a389298348eecf4f3980b11b5d47bc26fa724001bf"
    end
    on_intel do
      url "https://github.com/corcoran/airbud/releases/download/v#{version}/airbud-linux-x86_64.tar.gz"
      sha256 "92e45c65e9408f145ccdf05c145fc1597dd987bb98576948033130ced79809d8"
    end
  end

  def install
    bin.install "airbud"
    pkgshare.install "config.yaml.example"
  end

  def caveats
    dir = OS.mac? ? "$HOME/Library/Application Support/airbud" : "$HOME/.config/airbud"
    note = <<~EOS
      airbud reads its config from #{dir}/config.yaml.
      Run `airbud discover` to find MWAA environments and write it, or start from the example:
        mkdir -p "#{dir}"
        cp #{opt_pkgshare}/config.yaml.example "#{dir}/config.yaml"
    EOS
    note += "With XDG_CONFIG_HOME set, the folder is $XDG_CONFIG_HOME/airbud.\n" if OS.linux?
    note
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/airbud --version")
  end
end
