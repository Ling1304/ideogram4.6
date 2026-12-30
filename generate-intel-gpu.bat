@echo off
setlocal
cd /d "%~dp0"
set "PROMPT_TEXT=%~1"
if not defined PROMPT_TEXT set /p "PROMPT_TEXT=Describe the image: "
if not defined PROMPT_TEXT set "PROMPT_TEXT=a ginger cat in a tiny wizard hat reading a spellbook"
if not exist output mkdir output
set "OUT=output\image_%RANDOM%%RANDOM%.png"
vulkan\sd-cli.exe --diffusion-model models\ideogram_4.6-Q4_K_M.gguf --llm models\Qwen3-VL-8B-Instruct-Q4_K_M.gguf --vae models\flux2-vae.safetensors -p "%PROMPT_TEXT%" --steps 12 -W 512 -H 512 --offload-to-cpu -s -1 -o "%OUT%"
if errorlevel 1 (echo FAILED - see the messages above, and README.txt) else (echo Saved to %OUT%)
pause
