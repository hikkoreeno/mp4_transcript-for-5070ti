import customtkinter as ctk
from tkinter import filedialog, messagebox
import threading
import os
import socket
import sys
from transcriber import Transcriber

# Single instance lock using socket
# This ensures that only one instance of the app can run at a time.
lock_socket = None

def create_lock():
    global lock_socket
    try:
        lock_socket = socket.socket(socket.AF_INET, socket.SOCK_STREAM)
        lock_socket.bind(('127.0.0.1', 47201)) # Unique port for this app
    except socket.error:
        return False
    return True

# Set appearance
ctk.set_appearance_mode("Dark")
ctk.set_default_color_theme("blue")

class App(ctk.CTk):
    def __init__(self):
        super().__init__()

        self.title("AI MP4 Transcriber")
        self.geometry("700x500")

        self.transcriber = Transcriber()
        self.is_processing = False

        # Grid layout
        self.grid_columnconfigure(1, weight=1)
        self.grid_rowconfigure(0, weight=1)

        # Sidebar
        self.sidebar_frame = ctk.CTkFrame(self, width=140, corner_radius=0)
        self.sidebar_frame.grid(row=0, column=0, rowspan=4, sticky="nsew")
        self.logo_label = ctk.CTkLabel(self.sidebar_frame, text="Antigravity\nTranscription", font=ctk.CTkFont(size=20, weight="bold"))
        self.logo_label.grid(row=0, column=0, padx=20, pady=(20, 10))
        
        self.gpu_status = "GPU: OK" if self.transcriber.device == "cuda" else "GPU: NO (using CPU)"
        self.gpu_label = ctk.CTkLabel(self.sidebar_frame, text=self.gpu_status, font=ctk.CTkFont(size=12))
        self.gpu_label.grid(row=1, column=0, padx=20, pady=10)

        # Main Content
        self.main_frame = ctk.CTkFrame(self, corner_radius=10)
        self.main_frame.grid(row=0, column=1, padx=20, pady=20, sticky="nsew")
        self.main_frame.grid_columnconfigure(0, weight=1)

        self.title_label = ctk.CTkLabel(self.main_frame, text="MP4 to Text Converter", font=ctk.CTkFont(size=24, weight="bold"))
        self.title_label.grid(row=0, column=0, padx=20, pady=(40, 20))

        # File Selection
        self.file_frame = ctk.CTkFrame(self.main_frame, fg_color="transparent")
        self.file_frame.grid(row=1, column=0, padx=20, pady=10, sticky="ew")
        self.file_frame.grid_columnconfigure(1, weight=1)

        self.select_file_btn = ctk.CTkButton(self.file_frame, text="Select MP4 File", command=self.select_file)
        self.select_file_btn.grid(row=0, column=0, padx=(0, 10))
        self.file_label = ctk.CTkLabel(self.file_frame, text="No file selected", anchor="w")
        self.file_label.grid(row=0, column=1, sticky="ew")

        # Folder Selection
        self.folder_frame = ctk.CTkFrame(self.main_frame, fg_color="transparent")
        self.folder_frame.grid(row=2, column=0, padx=20, pady=10, sticky="ew")
        self.folder_frame.grid_columnconfigure(1, weight=1)

        self.select_folder_btn = ctk.CTkButton(self.folder_frame, text="Select Output Folder", command=self.select_folder)
        self.select_folder_btn.grid(row=0, column=0, padx=(0, 10))
        self.folder_label = ctk.CTkLabel(self.folder_frame, text=os.getcwd(), anchor="w")
        self.folder_label.grid(row=0, column=1, sticky="ew")

        # Progress
        self.progress_label = ctk.CTkLabel(self.main_frame, text="Ready")
        self.progress_label.grid(row=3, column=0, padx=20, pady=(20, 5))
        self.progress_bar = ctk.CTkProgressBar(self.main_frame)
        self.progress_bar.grid(row=4, column=0, padx=20, pady=10, sticky="ew")
        self.progress_bar.set(0)

        # Start Button
        self.start_btn = ctk.CTkButton(self.main_frame, text="Start Transcription", height=40, font=ctk.CTkFont(size=14, weight="bold"), command=self.start_task)
        self.start_btn.grid(row=5, column=0, padx=20, pady=40)

        self.input_file = ""
        self.output_dir = os.getcwd()

    def select_file(self):
        file = filedialog.askopenfilename(filetypes=[("MP4 files", "*.mp4"), ("All files", "*.*")])
        if file:
            self.input_file = file
            self.file_label.configure(text=os.path.basename(file))

    def select_folder(self):
        folder = filedialog.askdirectory()
        if folder:
            self.output_dir = folder
            self.folder_label.configure(text=folder)

    def update_progress(self, text, value):
        self.progress_label.configure(text=text)
        self.progress_bar.set(value)
        self.update_idletasks()

    def start_task(self):
        if not self.input_file:
            messagebox.showwarning("Warning", "Please select an MP4 file.")
            return
        if self.is_processing:
            return

        self.is_processing = True
        self.start_btn.configure(state="disabled", text="Processing...")
        
        # Run in thread to not freeze GUI
        threading.Thread(target=self.run_transcription, daemon=True).start()

    def run_transcription(self):
        try:
            self.transcriber.transcribe(self.input_file, self.output_dir, self.update_progress)
            messagebox.showinfo("Success", "Transcription complete!")
        except Exception as e:
            messagebox.showerror("Error", f"An error occurred: {str(e)}")
            self.update_progress("Error occurred", 0)
        finally:
            self.is_processing = False
            self.start_btn.configure(state="normal", text="Start Transcription")
            self.update_progress("Ready", 0)

if __name__ == "__main__":
    print("Main GUI initializing...")
    try:
        if not create_lock():
            print("ERROR: Lock creation failed (app already running).")
            root = ctk.CTk()
            root.withdraw()
            messagebox.showwarning("Warning", "The application is already running.\nPlease check the background processes or taskbar.")
            sys.exit(0)
        
        print("Starting App mainloop...")
        app = App()
        app.mainloop()
        print("App mainloop exited normally.")
    except Exception as e:
        print(f"CRITICAL ERROR: {str(e)}")
        import traceback
        traceback.print_exc()
        input("Press Enter to close...")
