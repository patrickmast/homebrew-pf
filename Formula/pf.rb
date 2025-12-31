class Pf < Formula
  desc "Fast terminal folder picker with fuzzy search"
  homepage "https://github.com/patrickmast/pf"
  url "https://github.com/patrickmast/pf.git", tag: "v1.0.0"
  license "MIT"

  depends_on "go" => :build

  def install
    system "go", "build", *std_go_args(ldflags: "-s -w")
  end

  def caveats
    <<~EOS
      To complete installation, add the shell function:
        pf --install
      Then reload your shell:
        source ~/.zshrc
    EOS
  end

  test do
    assert_match "folder picker", shell_output("#{bin}/pf --help 2>&1")
  end
end
