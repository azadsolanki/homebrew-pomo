class Pomo < Formula
  desc "Minimal Pomodoro timer with session tagging and focus analytics"
  homepage "https://github.com/azadsolanki/pomo"
  url "https://github.com/azadsolanki/pomo/releases/download/v1.0.0/pomo-v1.0.0.tar.gz"
  sha256 "3c6bb9f830f72d78fa67c946057d0dee798c5eac6576341d95597bbcbbab6a46"
  license "MIT"
  version "1.0.0"

  def install
    libexec.install "index.html"
    (bin/"pomo").write <<~EOS
      #!/bin/bash
      if [[ "$OSTYPE" == "darwin"* ]]; then
        open "#{libexec}/index.html"
      elif command -v xdg-open &>/dev/null; then
        xdg-open "#{libexec}/index.html"
      else
        echo "Pomo is installed. Open this file in your browser:"
        echo "#{libexec}/index.html"
      fi
    EOS
  end

  test do
    assert_predicate bin/"pomo", :exist?
    assert_predicate libexec/"index.html", :exist?
  end
end
