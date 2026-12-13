class ActualBudgetTransformer < Formula
  desc "Launcher for the bank statement import CLI (afrossard/actual-budget-transformer)"
  homepage "https://github.com/afrossard/actual-budget-transformer"
  url "https://github.com/afrossard/actual-budget-transformer/releases/download/0.6.0/actual-budget-transformer-0.6.0.tar.gz"
  sha256 "554de503b6c538111c6c518369b856739b2ab60078d88660f38fa9813a8c3b2c"
  license "Unlicense"

  bottle do
    root_url "https://ghcr.io/v2/afrossard/tap"
    rebuild 1
    manifest_sha256 "9562b77392e13ae632a14d60d67c31b1c0f03f04b22e3eae00153b1f26a91cf7"
    sha256 cellar: :any_skip_relocation, all: "190a9e455878070d5c2f405ab75024d3381d9db81cd147ec7d2ab73702075450"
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
