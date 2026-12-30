@echo off
setlocal
cd /d "%~dp0"
set "HF=https://huggingface.co"
set "SD=https://github.com/leejet/stable-diffusion.cpp/releases/download/master-1352-400a530"
if not exist models mkdir models
if not exist downloads mkdir downloads
echo This downloads about 11.2 GB. If it stops, run it again and it continues.
echo.
call :get "downloads\vulkan.zip" "%SD%/sd-master-400a530-bin-win-vulkan-x64.zip" 8deed846e8ca3d3aff009f64bbde37b23719b9484e8fd091382640bfecce694a || goto :failed
call :get "downloads\cpu.zip" "%SD%/sd-master-400a530-bin-win-cpu-x64.zip" 3e33a8c40f7527dcf2a9e0942f44df200529badc1ba7e747c3bc023dcd7e4be0 || goto :failed
call :get "models\flux2-vae.safetensors" "%HF%/Comfy-Org/Flux-2-Dev/resolve/9630c1b4b6e690497ae0c19bb6b1b35d4ebedcb7/split_files/vae/flux2-vae.safetensors" d64f3a68e1cc4f9f4e29b6e0da38a0204fe9a49f2d4053f0ec1fa1ca02f9c4b5 || goto :failed
call :get "models\Qwen3-VL-8B-Instruct-Q4_K_M.gguf" "%HF%/unsloth/Qwen3-VL-8B-Instruct-GGUF/resolve/b93a7ee713758252c555be4210c00540df954dc2/Qwen3-VL-8B-Instruct-Q4_K_M.gguf" 108e7ff92b78eefd3db4741885104acba514255c11b617d3c7b197a5f46efe89 || goto :failed
call :get "models\ideogram_4.6-Q4_K_M.gguf" "%HF%/leejet/Ideogram-4.6-dev-GGUF/resolve/b04f25e3dbe125cfbcd83d4eeea372eef9ebd70b/ideogram_4.6-Q4_K_M.gguf" 9eab2ae11245f83db74bae76af1a6fae24d68f5de6fdcfb90ff8bd84a4323f0e || goto :failed
call :unzip vulkan || goto :failed
call :unzip cpu || goto :failed
echo.
echo DONE. Double-click generate-intel-gpu.bat to make a picture.
pause
exit /b 0

:failed
echo.
echo FAILED - see the message above. Run download.bat again to continue.
pause
exit /b 1

:get
if exist "%~1" goto :check
echo Downloading %~1
"%SystemRoot%\System32\curl.exe" -fL --retry 5 --retry-delay 5 -C - -o "%~1.part" "%~2"
if errorlevel 1 exit /b 1
move /y "%~1.part" "%~1" >nul || exit /b 1
:check
echo Checking %~1
"%SystemRoot%\System32\certutil.exe" -hashfile "%~1" SHA256 | "%SystemRoot%\System32\findstr.exe" /i /c:"%~3" >nul
if errorlevel 1 (
  echo The file %~1 is damaged. Delete it, then run download.bat again.
  exit /b 1
)
exit /b 0

:unzip
echo Unpacking %~1
if not exist "%~1" mkdir "%~1"
"%SystemRoot%\System32\tar.exe" -xf "downloads\%~1.zip" -C "%~1"
exit /b %errorlevel%
