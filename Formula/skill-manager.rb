class SkillManager < Formula
  desc "Build tool for agent skills: CLI deps, skill references, MCP servers"
  homepage "https://github.com/haydenrear/tla-spec-dev-plugin"
  url "https://github.com/haydenrear/tla-spec-dev-plugin/releases/download/v0.31.1/skill-manager-0.31.1.tar.gz"
  sha256 "dec99a9bacdc02af08cab0853de563bb6f605cb421eb8b1cd6843d17e591971c"
  license "Apache-2.0"

  depends_on "openjdk@21"
  depends_on "uv"

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"bin/skill-manager"
  end

  def caveats
    <<~EOS
      The virtual-mcp-gateway runs under uv. The first time you invoke
      `skill-manager gateway up`, uv will materialize the gateway venv at:
        #{libexec}/share/virtual-mcp-gateway/.venv

      Java is provided by openjdk@21 (a brew dependency). If `java -version`
      fails, run:
        brew link --force openjdk@21
    EOS
  end

  test do
    assert_match "skill-manager", shell_output("#{bin}/skill-manager --version")
  end
end
