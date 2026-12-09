class Airbud < Formula
  desc "Airflow TUI to view, trigger and clear DAGs and manage variables and connections"
  homepage "https://github.com/corcoran/airbud"
  version "0.2.1"

  on_macos do
    on_arm do
      url "https://github.com/corcoran/airbud/releases/download/v#{version}/airbud-macos-arm64.tar.gz"
      sha256 "0708cde255b2b85d5153b71e2582d045ea6a0f2ab2c952461e7f7345e7e6c1ab"
    end
    on_intel do
      url "https://github.com/corcoran/airbud/releases/download/v#{version}/airbud-macos-intel.tar.gz"
      sha256 "8048e7efc03b767ecb8889e344148c80c413cee43a7c8aebe909d168a94a553a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/corcoran/airbud/releases/download/v#{version}/airbud-linux-aarch64.tar.gz"
      sha256 "e16a077591d2025c9aaa3c4865f895d94e0bae75cd8e2443540f5cd4f88d5eac"
    end
    on_intel do
      url "https://github.com/corcoran/airbud/releases/download/v#{version}/airbud-linux-x86_64.tar.gz"
      sha256 "dbb4cf66a9b000ed684c1c20a7be86e20250698d72d21a2720b47953c1758ffe"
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
