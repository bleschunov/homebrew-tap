class WhisperTranscribe < Formula
  desc "Whisper transcription with timestamps every 3-4 words"
  homepage "https://github.com/bleschunov/whisper-transcribe"
  url "https://github.com/bleschunov/whisper-transcribe/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "ad73c8b61a7d240f75a03e97b78e4840613bf0cefdda665df23feaf47067560a"
  license "MIT"

  depends_on "ffmpeg"
  depends_on "uv"

  def install
    libexec.install "transcribe.py"
    (bin/"wt").write <<~SH
      #!/bin/bash
      exec "#{Formula["uv"].opt_bin}/uv" run --quiet --script "#{libexec}/transcribe.py" "$@"
    SH
  end

  def caveats
    <<~EOS
      Первый запуск `wt` скачает Python-зависимости (torch, whisper) и, при необходимости, модель.
      Для определения говорящих (-s) нужен HF_TOKEN, см. README:
        https://github.com/bleschunov/whisper-transcribe#определение-говорящих
    EOS
  end

  test do
    assert_path_exists libexec/"transcribe.py"
    assert_predicate bin/"wt", :executable?
  end
end
