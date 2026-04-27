import os
import subprocess
from faster_whisper import WhisperModel
import torch

class Transcriber:
    def __init__(self, model_size="small", device="cuda" if torch.cuda.is_available() else "cpu"):
        self.device = device
        self.model_size = model_size
        self.model = None

    def load_model(self):
        if self.model is None:
            # Use float16 for GPU, int8 for CPU
            compute_type = "float16" if self.device == "cuda" else "int8"
            print(f"Loading '{self.model_size}' model on {self.device}...")
            self.model = WhisperModel(self.model_size, device=self.device, compute_type=compute_type)

    def extract_audio(self, mp4_path, wav_path):
        """Extracts audio from MP4 using FFmpeg."""
        print(f"Extracting audio from {mp4_path}...")
        command = [
            "ffmpeg", "-i", mp4_path,
            "-vn", "-acodec", "pcm_s16le",
            "-ar", "16000", "-ac", "1",
            wav_path, "-y"
        ]
        subprocess.run(command, check=True, stdout=subprocess.PIPE, stderr=subprocess.PIPE)

    def format_timestamp(self, seconds):
        """Formats seconds into HH:MM:SS."""
        td = int(seconds)
        hours = td // 3600
        minutes = (td % 3600) // 60
        secs = td % 60
        return f"{hours:02d}:{minutes:02d}:{secs:02d}"

    def transcribe(self, mp4_path, output_folder, progress_callback=None):
        wav_path = mp4_path.rsplit(".", 1)[0] + ".wav"
        try:
            if progress_callback:
                progress_callback("Extracting audio...", 0.1)
            
            self.extract_audio(mp4_path, wav_path)
            print(f"Extracted audio size: {os.path.getsize(wav_path)} bytes")
            
            if progress_callback:
                progress_callback("Loading model...", 0.2)
            
            self.load_model()
            
            if progress_callback:
                progress_callback("Transcribing... (this may take a while)", 0.3)
            
            print(f"Starting transcription with language='ja'...")
            # RTX 5070 Ti向けの高速化設定 (探索範囲を絞り、無音区間をスキップ)
            segments, info = self.model.transcribe(
                wav_path, 
                beam_size=1, 
                language="ja",
                vad_filter=True,
                vad_parameters=dict(min_silence_duration_ms=500)
            )
            
            # Estimate total duration for progress
            total_duration = info.duration
            print(f"Total audio duration: {total_duration}s")
            transcribed_text = []
            
            for segment in segments:
                print(f"Segment found: [{segment.start:.1f}s -> {segment.end:.1f}s] {segment.text[:30]}...")
                start_fmt = self.format_timestamp(segment.start)
                end_fmt = self.format_timestamp(segment.end)
                transcribed_text.append(f"[{start_fmt} -> {end_fmt}] {segment.text}")
                if progress_callback:
                    progress = 0.3 + (segment.end / total_duration) * 0.6
                    progress_callback(f"Transcribing... {segment.end:.1f}s / {total_duration:.1f}s", progress)
            
            if not transcribed_text:
                print("WARNING: No text was transcribed.")
            else:
                print(f"Successfully transcribed {len(transcribed_text)} segments.")

            # Save results
            base_name = os.path.basename(mp4_path).rsplit(".", 1)[0]
            output_path = os.path.join(output_folder, f"{base_name}_transcript.txt")
            
            with open(output_path, "w", encoding="utf-8") as f:
                f.write("\n".join(transcribed_text))
            
            if progress_callback:
                progress_callback(f"Done! Saved to {output_path}", 1.0)
            
            return output_path

        finally:
            if os.path.exists(wav_path):
                os.remove(wav_path)

if __name__ == "__main__":
    # Test script
    import sys
    if len(sys.argv) > 1:
        t = Transcriber()
        t.transcribe(sys.argv[1], ".")
    else:
        print("Usage: python transcriber.py path/to/video.mp4")
