class AgentRuntime < Formula
  desc "Launcher and cleanup script for the agent runtime (afrossard/container-base)"
  homepage "https://github.com/afrossard/container-base"
  url "https://github.com/afrossard/container-base/releases/download/5.2.1/container-base-5.2.1.tar.gz"
  sha256 "cc4d40d4d2166fc2f1fa1b415997bb78cdfcb6b2e02aad5517e3ca25149c7c3b"
  license "Unlicense"

  bottle do
    root_url "https://ghcr.io/v2/afrossard/tap"
    manifest_sha256 "92899086d74fbe09f9d29bc8636ac912f1ae4927b08aa371ed326aca5223bd36"
    sha256 cellar: :any_skip_relocation, all: "0d6716bb39f0448c3645d1055fb2d5c40d1c4de945a4aa082dbb69360fb9e97c"
  end

  def install
    libexec.install "scripts/launch-agent-runtime"
    libexec.install "scripts/cleanup-agent-sessions"
    (libexec/"lib").install "scripts/lib/agent-runtime.sh"
    bin.write_exec_script libexec/"launch-agent-runtime"
    bin.write_exec_script libexec/"cleanup-agent-sessions"
  end

  test do
    system "#{bin}/launch-agent-runtime", "--help"
    system "#{bin}/cleanup-agent-sessions", "--help"
  end
end
