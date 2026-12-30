# Ideogram 4.6 dev (4-bit) on Windows with Intel graphics

Scripts that download and run the Q4_K_M version of Ideogram 4.6 dev with
[stable-diffusion.cpp](https://github.com/leejet/stable-diffusion.cpp).
This is an unofficial setup, not made or endorsed by Ideogram. The model files are not stored in this repo.

## Setup

1. Click **Code > Download ZIP** and extract it to a normal folder with at least 12 GB free.
2. Double-click `download.bat`. It downloads about 11.2 GB and checks every file. If it stops, run it again and it continues.
3. Update the Intel graphics driver and close other programs.
4. Double-click `generate-intel-gpu.bat` and type what you want to see. Pictures are saved in `output`.

If Windows warns about an unknown publisher, that is because the scripts are not signed. You can open them in Notepad to read them first.

## If it fails

- Try `generate-cpu.bat`. It is slower but does not use the graphics chip.
- "DLL not found": install the Microsoft Visual C++ Redistributable (x64).
- Out of memory: the model files are about 10.4 GB, so 16 GB RAM is tight. Close more programs, or lower `-W` and `-H` in the `.bat` (multiples of 16, minimum 256).
- For larger pictures, raise `-W` and `-H`, for example to 1024.

## What gets downloaded

| File | Size | Source |
|---|---|---|
| Image model | 5.8 GB | [leejet/Ideogram-4.6-dev-GGUF](https://huggingface.co/leejet/Ideogram-4.6-dev-GGUF) (community conversion) |
| Text encoder | 5.0 GB | [unsloth/Qwen3-VL-8B-Instruct-GGUF](https://huggingface.co/unsloth/Qwen3-VL-8B-Instruct-GGUF) |
| VAE | 0.3 GB | [Comfy-Org/Flux-2-Dev](https://huggingface.co/Comfy-Org/Flux-2-Dev) |
| Program | 45 MB | [stable-diffusion.cpp release master-1352-400a530](https://github.com/leejet/stable-diffusion.cpp/releases/tag/master-1352-400a530) |

## Licence

The Ideogram 4.6 weights are under the
[Ideogram 4.6 Non-Commercial licence](https://github.com/ideogram-oss/ideogram4.6/blob/main/model_licenses/LICENSE-IDEOGRAM-4-6-NON-COMMERCIAL).
Read it before any commercial use. The other files have their own licences on their source pages.
