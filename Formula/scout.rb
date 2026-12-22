# scout lives in a PRIVATE repo: the source arrives over git+ssh, so the
# installing machine's own SSH key is the auth (as for mwrelay): no tokens, no
# tarballs. using: :git is required (scp-style URLs are not auto-detected),
# and the tag + revision pin is the integrity check: Homebrew refuses the fetch
# if the tag does not resolve to exactly that commit. Only the CLI is
# installed; the server, scoutd, runs as a container.
class Scout < Formula
  desc "CLI of scout: the brief, ideas, strategies and accounts of your scout server"
  homepage "https://github.com/w4jnl/scout"
  url "git@github.com:w4jnl/scout.git",
      using:    :git,
      tag:      "v0.3.3",
      revision: "2889da5a2b43226230d68af733ebefd76d0c5df0" # scripts/release.sh keeps these two lines current
  head "git@github.com:w4jnl/scout.git", using: :git, branch: "main"

  depends_on "go" => :build

  def install
    # Stamped like the repo's Makefile: the version, the short commit, the UTC
    # date. The commit comes from the pinned revision (or HEAD's), because the
    # build sandbox keeps git from the user's global config.
    commit = if build.head?
      Utils.git_short_head
    else
      stable.specs[:revision].to_s[0, 7]
    end
    ldflags = %W[
      -s -w -buildid=
      -X github.com/w4jnl/scout/internal/version.Version=#{version}
      -X github.com/w4jnl/scout/internal/version.Commit=#{commit}
      -X github.com/w4jnl/scout/internal/version.Date=#{time.iso8601}
    ]
    ENV["CGO_ENABLED"] = "0"
    system "go", "build", *std_go_args(ldflags:), "./cmd/scout"
    # `scout completion` came after 0.2.0.
    if (buildpath/"cmd/scout/completion.go").exist?
      generate_completions_from_executable(bin/"scout", "completion", shells: [:bash, :zsh])
    end
  end

  def caveats
    <<~EOS
      Sign in to your scout once; the browser asks you to approve this device:
        scout login https://scout.w4j.nl
      Then scout status, scout brief, scout ideas; scout --help lists the rest.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/scout version")
  end
end
