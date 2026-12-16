# typed: false
# frozen_string_literal: true

# Formula for Shadesmar (bonjoski/shadesmar)
# Interactive multi-layer Go feature and security explorer
class Shadesmar < Formula
  desc "Interactive multi-layer Go feature and security explorer"
  homepage "https://github.com/bonjoski/shadesmar"
  url "https://github.com/bonjoski/shadesmar/archive/refs/tags/v0.2.1.tar.gz"
  sha256 "5e8dc72e2ba78f669d17d65c2155744a548485be5db6b2b35e46557ced15f02a"
  license "Apache-2.0"
  head "https://github.com/bonjoski/shadesmar.git", branch: "main"

  depends_on "go" => :build

  def install
    ldflags = %W[
      -s -w
      -X github.com/bonjoski/shadesmar/pkg/version.Version=#{version}
    ]

    system "go", "build", *std_go_args(ldflags: ldflags.join(" ")), "./cmd/shadesmar"
  end

  test do
    assert_match "shadesmar v#{version}", shell_output("#{bin}/shadesmar --version")
  end
end
