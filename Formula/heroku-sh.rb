class HerokuSh < Formula
  desc "Manage Heroku apps with a dependency-free shell script"
  homepage "https://github.com/dentarg/heroku-cli/tree/shell-port"
  url "https://github.com/dentarg/heroku-cli/archive/f0dec9923650192dcc11b4acd7a823bd5f2447f8.tar.gz"
  version "0.1.0"
  sha256 "782508d6c04dedc7e9602b03ebe87b105ac56a402077443a3d895d606479fbb4"
  license "ISC"

  uses_from_macos "curl"

  # macOS 15 and later ship jq in /usr/bin
  on_sonoma :or_older do
    depends_on "jq"
  end

  on_linux do
    depends_on "jq"
  end

  conflicts_with "heroku", because: "both install a `heroku` executable"

  def install
    bin.install "heroku"
  end

  test do
    assert_match "heroku-sh/#{version}", shell_output("#{bin}/heroku version")
    assert_match "missing required flag --app", shell_output("#{bin}/heroku config 2>&1", 1)
    ENV["HEROKU_API_KEY"] = "test-token"
    assert_equal "test-token\n", shell_output("#{bin}/heroku auth:token")
  end
end
