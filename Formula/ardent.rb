# typed: false
# frozen_string_literal: true

# Formula for Ardent (bonjoski/ardent)
# Local sovereign model and prompt coding-task A/B evaluation harness
class Ardent < Formula
  desc "Local sovereign model and prompt coding-task A/B evaluation harness"
  homepage "https://github.com/bonjoski/ardent"
  url "https://github.com/bonjoski/ardent/archive/refs/tags/v0.2.1.tar.gz"
  sha256 "30888578e139da3221e702e10de16304af2dee72645c01b206319222ad82ac01"
  license "Apache-2.0"
  head "https://github.com/bonjoski/ardent.git", branch: "main"

  depends_on "go" => :build

  def install
    ldflags = %W[
      -s -w
      -X github.com/bonjoski/ardent/pkg/version.Version=#{version}
    ]

    system "go", "build", *std_go_args(ldflags: ldflags.join(" ")), "./cmd/ardent"
  end

  test do
    assert_match "ardent v#{version}", shell_output("#{bin}/ardent --version")
  end
end
