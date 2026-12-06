class Airbud < Formula
  desc "Airflow TUI to view, trigger and clear DAGs and manage variables and connections"
  homepage "https://github.com/corcoran/airbud"
  version "0.1.0"

  on_macos do
    on_arm do
      url "https://github.com/corcoran/airbud/releases/download/v#{version}/airbud-macos-arm64.tar.gz"
      sha256 "4cb5f8cc03c1138c07c3e527f00cb3bd3a7333a2edec6b147879a5edc43198c7"
    end
    on_intel do
      url "https://github.com/corcoran/airbud/releases/download/v#{version}/airbud-macos-intel.tar.gz"
      sha256 "1154d9a78071aabbe793741ec6cb6abcb135a468bf5d76a7cb8f135eb998d55d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/corcoran/airbud/releases/download/v#{version}/airbud-linux-aarch64.tar.gz"
      sha256 "0d41e8d6136c40772548603545c8260c869fb4b1b2baa16f7b1dd9d7da45de07"
    end
    on_intel do
      url "https://github.com/corcoran/airbud/releases/download/v#{version}/airbud-linux-x86_64.tar.gz"
      sha256 "532b1c9edf4ed0698fc797ca0b3a3ae1d99a0957b18fbde9bed070a99357d132"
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
