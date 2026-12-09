class Avair < Formula
  desc "Command-line access to Avair campaigns, playbooks, tasks, and tools"
  homepage "https://www.avair.ai/resources/cli"
  url "https://registry.npmjs.org/@avair/cli/-/cli-0.2.4.tgz"
  sha256 "5697c231a30f8493d809e8e11f03028353e823c54e8c41a5eb9a83cceb4c5a38"
  license "MIT"

  depends_on "node@22"

  def install
    system Formula["node@22"].opt_bin/"npm", "install", *std_npm_args
    (bin/"avair").write_env_script libexec/"bin/avair", PATH: "#{Formula["node@22"].opt_bin}:$PATH"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/avair --version")
  end
end
