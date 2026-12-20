# typed: false
# frozen_string_literal: true

# Formula for Ardent (bonjoski/ardent)
# Local sovereign model and prompt coding-task A/B evaluation harness
class Ardent < Formula
  desc "Local sovereign model and prompt coding-task A/B evaluation harness"
  homepage "https://github.com/bonjoski/ardent"
  url "https://github.com/bonjoski/ardent/archive/refs/tags/v0.1.3.tar.gz"
  sha256 "58b78da45283f87482e9270b58bea843470e091c7bf5c19f73098ced6981e365"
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
