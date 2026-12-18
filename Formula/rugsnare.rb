class Rugsnare < Formula
  desc "Detect changes to MCP tool contracts"
  homepage "https://rugsnare.com/"
  url "https://registry.npmjs.org/rugsnare/-/rugsnare-1.8.0.tgz"
  mirror "https://github.com/Paraphern/rugsnare/releases/download/v1.8.0/rugsnare-1.8.0.tgz"
  sha256 "30256ed8aeeba989e30a828b45f6afbbd7706a703074aa728994c1f93fb04eca"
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
  end
end
