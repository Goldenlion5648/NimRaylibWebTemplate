# This file is a modified version based on examples shown in
# https://github.com/bitnom/nim-to-wasm-guide
# https://github.com/treeform/nim_emscripten_tutorial

if defined(emscripten):
  # This path will only run if -d:emscripten is passed to nim.

  --nimcache:tmp # Store intermediate files close by in the ./tmp dir.

  --os:linux # Emscripten pretends to be linux.
  --cpu:wasm32 # Emscripten is 32bits.
  --cc:clang # Emscripten is very close to clang, so we ill replace it.
  when defined(windows):
    --clang.exe:emcc.bat  # Replace C
    --clang.linkerexe:emcc.bat # Replace C linker
    --clang.cpp.exe:emcc.bat # Replace C++
    --clang.cpp.linkerexe:emcc.bat # Replace C++ linker.
  else:
    --clang.exe:emcc  # Replace C
    --clang.linkerexe:emcc # Replace C linker
    --clang.cpp.exe:emcc # Replace C++
    --clang.cpp.linkerexe:emcc # Replace C++ linker.
  --listCmd # List what commands we are running so that we can debug them.

  --gc:arc # GC:arc is friendlier with crazy platforms.
  --exceptions:goto # Goto exceptions are friendlier with crazy platforms.
  --define:noSignalHandler # Emscripten doesn't support signal handlers.
  --threads:on
  --panics:on

  --passL:"-L. -lraylib" # Link Raylib, ensure path is correct
  switch("passL", "-s USE_WEBGL2=1 -s ALLOW_MEMORY_GROWTH=1 -O3 -s ASYNCIFY")
  switch("passL", "-o index.html --shell-file shell_minimal.html")
  switch("passL", "--preload-file resources")
  # Pass this to Emscripten linker to generate html file scaffold for us.
  # switch("passL", "-o step3.html --shell-file shell_minimal.html -s USE_WEBGL2=1 -s MAX_WEBGL_VERSION=2 -s MIN_WEBGL_VERSION=1 -s FULL_ES3=1")
