# typed: false
# frozen_string_literal: true

# Formula for Dustbringer (bonjoski/dustbringer)
# Interactive counterfactual security fuzzer and regression test synthesizer
class Dustbringer < Formula
  desc "Interactive counterfactual security fuzzer and regression test synthesizer"
  homepage "https://github.com/bonjoski/dustbringer"
  url "https://github.com/bonjoski/dustbringer/archive/refs/tags/v0.1.1.tar.gz"
  sha256 "388bcb302a640c15f1af3803f158be4b24e71aae2825b4cf1737886623b7f917"
  license "Apache-2.0"
  head "https://github.com/bonjoski/dustbringer.git", branch: "main"

  depends_on "go" => :build

  def install
    ldflags = %W[
      -s -w
      -X github.com/bonjoski/dustbringer/pkg/version.Version=#{version}
    ]

    system "go", "build", *std_go_args(ldflags: ldflags.join(" ")), "./cmd/dustbringer"
  end

  test do
    assert_match "dustbringer v#{version}", shell_output("#{bin}/dustbringer --version")
  end
end
