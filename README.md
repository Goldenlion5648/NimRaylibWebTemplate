# How to Build your Naylib (raylib nim) game for web


In this example "small_example.nim" is the raylib nim program that we want to upload.

The part before "." must be the same for the `.nim` and `.nims` files. (Meaning since the program is called `small_example.nim`, the config script must be called `small_example.nims`, with an 's' at the end.)

Assuming emscripten is in your path, run this to activate emscripten:
```
emsdk_env.bat
```

Then run this, which will compile your nim program and run the `.nims` file too:
```
nim c -d:emscripten small_example.nim
```

Then in a another terminal, in the same directory, run 

```
python server.py
```

Your game should show up if you go to http://localhost:8000/. Don't worry about the game window not lining up how it should. If you are exporting to itch.io, it will show up correctly there.

To make the itch bundle, you can run this:
```
python bundle_for_itch.py
```
This will output `web_build.zip`, which is what you would want to upload to itch.

# Loading Game Assets aka Resources

Your game assets get loaded from the `resources` folder.

# Credits

Thanks to these for giving a starting point:
https://github.com/bitnom/nim-to-wasm-guide
https://github.com/treeform/nim_emscripten_tutorial
