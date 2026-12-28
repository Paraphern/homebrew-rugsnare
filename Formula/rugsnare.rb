class Rugsnare < Formula
  desc "Detect changes to MCP tool contracts"
  homepage "https://rugsnare.com/"
  url "https://registry.npmjs.org/rugsnare/-/rugsnare-1.10.1.tgz"
  mirror "https://github.com/Paraphern/rugsnare/releases/download/v1.10.1/rugsnare-1.10.1.tgz"
  sha256 "624871db45cd10623d84088950ab197bdb6ba133db61ef861ef6b84802c94214"
  license "Apache-2.0"

  depends_on "node"

  def install
    libexec.install "src", "package.json"
    (bin/"rugsnare").write <<~SH
      #!/bin/sh
      exec "#{Formula["node"].opt_bin}/node" "#{libexec}/src/cli.js" "$@"
    SH
  end

  test do
    assert_equal "rugsnare #{version}", shell_output("#{bin}/rugsnare --version").strip
    assert_match "rugsnare verify", shell_output("#{bin}/rugsnare --help")
  end
end
