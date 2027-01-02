# typed: false
# frozen_string_literal: true

# Formula for Oathgate (bonjoski/oathgate)
# Instant Copy-on-Write time-travel workspace checkpoints for coding agents
class Oathgate < Formula
  desc "Instant Copy-on-Write time-travel workspace checkpoints for coding agents"
  homepage "https://github.com/bonjoski/oathgate"
  url "https://github.com/bonjoski/oathgate/archive/refs/tags/v0.3.0.tar.gz"
  sha256 "f3a83a5b45f1a8031137e9b680f92118d72a094bcddea43afa7fe5dddd59a10a"
  license "Apache-2.0"
  head "https://github.com/bonjoski/oathgate.git", branch: "main"

  depends_on "go" => :build

  def install
    ldflags = %W[
      -s -w
      -X github.com/bonjoski/oathgate/pkg/version.Version=#{version}
    ]

    system "go", "build", *std_go_args(ldflags: ldflags.join(" ")), "./cmd/oathgate"
  end

  test do
    assert_match "oathgate v#{version}", shell_output("#{bin}/oathgate --version")
  end
end
