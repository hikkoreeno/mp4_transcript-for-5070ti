import subprocess
import os
import sys

def launch():
    # Get the directory of the current executable
    if getattr(sys, 'frozen', False):
        current_dir = os.path.dirname(sys.executable)
    else:
        current_dir = os.path.dirname(os.path.abspath(__file__))

    main_script = os.path.join(current_dir, "main_gui.py")
    python_exe = r"C:\Users\hikko\AppData\Local\Programs\Python\Python313\pythonw.exe"

    if not os.path.exists(main_script):
        # Fallback to hardcoded path if relative fails
        main_script = r"c:\Users\hikko\OneDrive\ドキュメント\Antigravity ファイル\mp4script\main_gui.py"

    if os.path.exists(main_script):
        subprocess.Popen([python_exe, main_script], cwd=current_dir)
    else:
        import ctypes
        ctypes.windll.user32.MessageBoxW(0, f"Cannot find {main_script}", "Error", 0x10)

if __name__ == "__main__":
    launch()
