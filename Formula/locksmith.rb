# typed: false
# frozen_string_literal: true

class Locksmith < Formula
  desc "Secure keychain-backed secrets manager with biometric authentication"
  homepage "https://github.com/bonjoski/locksmith"
  version "3.6.3"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/bonjoski/locksmith/releases/download/v3.6.3/locksmith-darwin-arm64"
      sha256 "01841ae4f4ef4cf24580ab5d1ee6527f82ea3e5b6e1560aa85112357590b44f2"

      resource "summon-arm64" do
        url "https://github.com/bonjoski/locksmith/releases/download/v3.6.3/summon-locksmith-darwin-arm64"
        sha256 "e80f1abb62ebfeb19fe9d5dbc5c50ec528c0d1c2f580ca16264c881af90f1f3d"
      end

      resource "git-credential-arm64" do
        url "https://github.com/bonjoski/locksmith/releases/download/v3.6.3/git-credential-locksmith-darwin-arm64"
        sha256 "b5bdc98249ea71a213a175a536ad9394441f31800fcc73da0eb6b383d2a02b05"
      end

      resource "cockpit-arm64" do
        url "https://github.com/bonjoski/locksmith/releases/download/v3.6.3/locksmith-cockpit-darwin-arm64"
        sha256 "b9d4dd2f6aa5e7fe75f03279d99174befc86d9db7c19b6c4ea39fa1898fd4aa4"
      end

      def install
        bin.install "locksmith-darwin-arm64" => "locksmith"
        bin.install_symlink "locksmith" => "docker-credential-locksmith"
        resource("summon-arm64").stage do
          bin.install "summon-locksmith-darwin-arm64" => "summon-locksmith"
        end
        resource("git-credential-arm64").stage do
          bin.install "git-credential-locksmith-darwin-arm64" => "git-credential-locksmith"
        end
        resource("cockpit-arm64").stage do
          bin.install "locksmith-cockpit-darwin-arm64" => "locksmith-cockpit"
        end
      end
    else
      url "https://github.com/bonjoski/locksmith/releases/download/v3.6.3/locksmith-darwin-amd64"
      sha256 "df001628c8344612cc9d2f92197e076367683137079420c3b1317868c2ee46f9"

      resource "summon-amd64" do
        url "https://github.com/bonjoski/locksmith/releases/download/v3.6.3/summon-locksmith-darwin-amd64"
        sha256 "39d1466cee6c0322e77dd9fe3939471f0d43c6ffbf50e821c9b830786f8a7e6a"
      end

      resource "git-credential-amd64" do
        url "https://github.com/bonjoski/locksmith/releases/download/v3.6.3/git-credential-locksmith-darwin-amd64"
        sha256 "99f32cb251eb7131a0ac94b2738c3bbc5787a0e1903058321dfec520314fceb5"
      end

      resource "cockpit-amd64" do
        url "https://github.com/bonjoski/locksmith/releases/download/v3.6.3/locksmith-cockpit-darwin-amd64"
        sha256 "5a5e9d7dd40f6f19349184b2c6a1216acfabc7c8522924cdefc8ff82ae0f24b4"
      end

      def install
        bin.install "locksmith-darwin-amd64" => "locksmith"
        bin.install_symlink "locksmith" => "docker-credential-locksmith"
        resource("summon-amd64").stage do
          bin.install "summon-locksmith-darwin-amd64" => "summon-locksmith"
        end
        resource("git-credential-amd64").stage do
          bin.install "git-credential-locksmith-darwin-amd64" => "git-credential-locksmith"
        end
        resource("cockpit-amd64").stage do
          bin.install "locksmith-cockpit-darwin-amd64" => "locksmith-cockpit"
        end
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/bonjoski/locksmith/releases/download/v3.6.3/locksmith-linux-arm64"
      sha256 "c39861963853bce5d63086fd01ee5d5cc7caa066c7bc14c598fa06b1e304da42"

      resource "git-credential-linux-arm64" do
        url "https://github.com/bonjoski/locksmith/releases/download/v3.6.3/git-credential-locksmith-linux-arm64"
        sha256 "12d98120426e707ab45379f5d88c4113111a16d0de8b406aa0d70dd19743d376"
      end

      def install
        bin.install "locksmith-linux-arm64" => "locksmith"
        bin.install_symlink "locksmith" => "docker-credential-locksmith"
        resource("git-credential-linux-arm64").stage do
          bin.install "git-credential-locksmith-linux-arm64" => "git-credential-locksmith"
        end
      end
    else
      url "https://github.com/bonjoski/locksmith/releases/download/v3.6.3/locksmith-linux-amd64"
      sha256 "42493815a9b2bc17663bcb789a79efdc6ad6ff0234cc009950e153b482dad640"

      resource "git-credential-linux-amd64" do
        url "https://github.com/bonjoski/locksmith/releases/download/v3.6.3/git-credential-locksmith-linux-amd64"
        sha256 "cb80723c4ce7ada872d0e8cf4b6999c354de6674a1ab36f7b1f93c905b27c7c7"
      end

      def install
        bin.install "locksmith-linux-amd64" => "locksmith"
        bin.install_symlink "locksmith" => "docker-credential-locksmith"
        resource("git-credential-linux-amd64").stage do
          bin.install "git-credential-locksmith-linux-amd64" => "git-credential-locksmith"
        end
      end
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/locksmith --version 2>&1")
    assert_predicate bin/"git-credential-locksmith", :exist?
    assert_predicate bin/"docker-credential-locksmith", :exist?
    assert_predicate bin/"locksmith-cockpit", :exist? if OS.mac?
  end
end
