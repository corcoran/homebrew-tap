class Airbud < Formula
  desc "Airflow TUI to view, trigger and clear DAGs and manage variables and connections"
  homepage "https://github.com/corcoran/airbud"
  version "0.2.0"

  on_macos do
    on_arm do
      url "https://github.com/corcoran/airbud/releases/download/v#{version}/airbud-macos-arm64.tar.gz"
      sha256 "81c75ee8d0bc315a7a804250f49f7e95fc8a8ab1f374259f5ae30be7b51f5f1e"
    end
    on_intel do
      url "https://github.com/corcoran/airbud/releases/download/v#{version}/airbud-macos-intel.tar.gz"
      sha256 "c8dccd9096aede5fc0974af9e65f03cfb866d5fa841bdc25ed71819c73c91b92"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/corcoran/airbud/releases/download/v#{version}/airbud-linux-aarch64.tar.gz"
      sha256 "ebd5218cc9dad64ec2909dc62e9e3936458feab7a71c63403b87782d1011ddd4"
    end
    on_intel do
      url "https://github.com/corcoran/airbud/releases/download/v#{version}/airbud-linux-x86_64.tar.gz"
      sha256 "9913733fda04abb7b950938ff2795cdf38bd9f9fc8c83df7f43a383e0e0d84e1"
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
