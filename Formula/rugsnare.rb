class Rugsnare < Formula
  desc "Detect changes to MCP tool contracts"
  homepage "https://rugsnare.com/"
  url "https://registry.npmjs.org/rugsnare/-/rugsnare-1.7.2.tgz"
  sha256 "7fdfa33d8652e1fcb95e909e67e0440d3c006643de37b721bf50589102ccb84a"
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
