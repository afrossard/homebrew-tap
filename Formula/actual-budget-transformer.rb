class ActualBudgetTransformer < Formula
  desc "Launcher for the bank statement import CLI (afrossard/actual-budget-transformer)"
  homepage "https://github.com/afrossard/actual-budget-transformer"
  url "https://github.com/afrossard/actual-budget-transformer/releases/download/0.6.0/actual-budget-transformer-0.6.0.tar.gz"
  sha256 "554de503b6c538111c6c518369b856739b2ab60078d88660f38fa9813a8c3b2c"
  license "Unlicense"

  bottle do
    root_url "https://ghcr.io/v2/afrossard/tap"
    manifest_sha256 "c0c9cd7d539ee2be8b4c1749ca970bc67863e429c5632fe41774795ad84e226a"
    sha256 cellar: :any_skip_relocation, all: "5e30e6e04ab04b0f574fe867c8aceb5828ad4737c2153ef3392f8be760dbf4c5"
  end

  def install
    bin.install "scripts/abt-import"
  end

  # Not a dependency: msb may already be installed by its own installer, and a
  # second copy from brew would shadow or be shadowed by it.
  def caveats
    <<~EOS
      abt-import runs the CLI's image under msb, which this formula does not install.
      If `msb` is not on your PATH yet, install it with either of:
        brew install superradcompany/tap/microsandbox
        curl -fsSL https://install.microsandbox.dev | sh
    EOS
  end

  test do
    # A stub msb that records its arguments: the real one needs a hypervisor.
    (testpath/"msb").write <<~SH
      #!/bin/sh
      printf '%s\\n' "$@" > "#{testpath}/msb-args"
    SH
    chmod 0755, testpath/"msb"
    ENV.prepend_path "PATH", testpath

    system bin/"abt-import", "--help"
    args = (testpath/"msb-args").read
    # The release asset pins the image by digest (ADR 0008 in the source repo).
    assert_match %r{^ghcr\.io/afrossard/actual-budget-transformer:#{Regexp.escape(version.to_s)}@sha256:\h{64}$}, args
    assert_match "--help\n", args
  end
end
