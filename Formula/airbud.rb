class Airbud < Formula
  desc "Airflow TUI to view, trigger and clear DAGs and manage variables and connections"
  homepage "https://github.com/corcoran/airbud"
  version "0.1.1"

  on_macos do
    on_arm do
      url "https://github.com/corcoran/airbud/releases/download/v#{version}/airbud-macos-arm64.tar.gz"
      sha256 "b85de301d99247891fc630eaade9cb5ee0ba2fd8672eaf3305fb9e22119ccf80"
    end
    on_intel do
      url "https://github.com/corcoran/airbud/releases/download/v#{version}/airbud-macos-intel.tar.gz"
      sha256 "e647292e7108e4d9454b0a6d29605fe83c5b3d178298778c279c29869c1139d0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/corcoran/airbud/releases/download/v#{version}/airbud-linux-aarch64.tar.gz"
      sha256 "e37b0eee15b232c51024a336528c86c086f72633605e15cbcca3cbc943d41d08"
    end
    on_intel do
      url "https://github.com/corcoran/airbud/releases/download/v#{version}/airbud-linux-x86_64.tar.gz"
      sha256 "9dca145b86d789843a90651b0e1b0daf410afd85f4db9484411840a02932544c"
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
