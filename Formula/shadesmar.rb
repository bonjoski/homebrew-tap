# typed: false
# frozen_string_literal: true

# Formula for Shadesmar (bonjoski/shadesmar)
# Interactive multi-layer Go feature and security explorer
class Shadesmar < Formula
  desc "Interactive multi-layer Go feature and security explorer"
  homepage "https://github.com/bonjoski/shadesmar"
  url "https://github.com/bonjoski/shadesmar/archive/refs/tags/v0.3.0.tar.gz"
  sha256 "3ed234384fdb27cc636c2b50d5964c2b5b9f66920ad9dc9d976521cff4fedc65"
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
