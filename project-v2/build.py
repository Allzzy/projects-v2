import os
import re

def get_num(filename):
    match = re.match(r'^(\d+)', filename)
    return int(match.group(1)) if match else 9999

def build():
    split_dir = 'Split'

    if not os.path.isdir(split_dir):
        print(f"ERROR: '{split_dir}' folder not found. Run this from inside project v2/")
        return

    files = [f for f in os.listdir(split_dir) if f.endswith('.lua')]
    files.sort(key=get_num)

    print(f"Building from {len(files)} files in '{split_dir}/'...\n")

    header = (
        "-- ============================================================\n"
        "-- Chizuez Hub v2  (Allzzy Hub Style)\n"
        "-- Built automatically by build.py  --  DO NOT EDIT DIRECTLY\n"
        "-- Edit the files inside Split/ then run build.py again\n"
        "-- ============================================================\n\n"
        "if getgenv().ChizuezHubLoaded then return end\n"
        "getgenv().ChizuezHubLoaded = true\n\n"
        "-- Roblox services (shared globals)\n"
        "local Players         = game:GetService('Players')\n"
        "local UserInputService= game:GetService('UserInputService')\n"
        "local RunService      = game:GetService('RunService')\n"
        "local TweenService    = game:GetService('TweenService')\n"
        "local TeleportService = game:GetService('TeleportService')\n"
        "local HttpService     = game:GetService('HttpService')\n"
        "local lp              = Players.LocalPlayer\n"
        "local guiParent       = lp:WaitForChild('PlayerGui')\n\n"
    )

    chunks = []
    for filename in files:
        path = os.path.join(split_dir, filename)
        print(f"  [{get_num(filename):02d}] {filename}")
        try:
            with open(path, 'r', encoding='utf-8', errors='ignore') as f:
                content = f.read()
        except Exception as e:
            print(f"       WARNING: could not read {filename}: {e}")
            content = ""

        # Normalize CRLF -> LF
        content = content.replace('\r\n', '\n').replace('\r', '\n')

        block = (
            f"\n-- ===== {filename} =====\n"
            f"do\n"
            f"{content}\n"
            f"end\n"
        )
        chunks.append(block)

    final_output = header + ''.join(chunks)

    out_path = 'Release.lua'
    with open(out_path, 'w', encoding='utf-8', newline='\n') as f:
        f.write(final_output)

    kb = len(final_output) / 1024
    print(f"\n[OK] Build complete: {out_path}  ({kb:.1f} KB, {len(files)} files)")

if __name__ == '__main__':
    build()
