# typed: false
# frozen_string_literal: true

# Formula for Ardent (bonjoski/ardent)
# Local sovereign model and prompt coding-task A/B evaluation harness
class Ardent < Formula
  desc "Local sovereign model and prompt coding-task A/B evaluation harness"
  homepage "https://github.com/bonjoski/ardent"
  url "https://github.com/bonjoski/ardent/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "583c832ea3c0b3bc9542ececb8a13072daae4ee59e80c6c1e9f26b733ff71123"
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
