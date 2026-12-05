class ActualBudgetTransformer < Formula
  desc "Launcher for the bank statement import CLI (afrossard/actual-budget-transformer)"
  homepage "https://github.com/afrossard/actual-budget-transformer"
  url "https://github.com/afrossard/actual-budget-transformer/archive/refs/tags/0.5.0.tar.gz"
  sha256 "612d0f4a9e4ab1e2e0670556c7a022dd1f9711b5be8e8fdb420fbe4d247719ee"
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
    assert_match "ghcr.io/afrossard/actual-budget-transformer:#{version}\n", args
    assert_match "--help\n", args
  end
end
