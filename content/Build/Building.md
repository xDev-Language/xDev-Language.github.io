## Install the tools

On Windows, open the CLANG64 shell in [MSYS2](https://www.msys2.org/). Install the build tools and libraries.

```sh
pacman -S make mingw-w64-clang-x86_64-clang \
          mingw-w64-clang-x86_64-lld \
          mingw-w64-clang-x86_64-llvm \
          mingw-w64-clang-x86_64-pkgconf \
          mingw-w64-clang-x86_64-sdl3 \
          mingw-w64-clang-x86_64-glfw \
          mingw-w64-clang-x86_64-zlib \
          mingw-w64-clang-x86_64-libpng \
          mingw-w64-clang-x86_64-openssl \
          mingw-w64-clang-x86_64-curl
```

## Build xDev

Run this command from the xDev source directory.

```sh
make
```

The compiler goes into `bin`. The runtime library goes into `lib`. User libraries go into `lib/xdev`. The next `make` rebuilds the files affected by changes. `make clean` removes the build files.

Add the xDev `bin` directory to `PATH`. On Windows, also add the MSYS2 `clang64\bin` directory.

## First program

Build and run the game from the examples directory.

```sh
cd examples
xdev tictactoe.prg
./tictactoe
```

The executable is written to the current directory. xDev links the libraries in `lib/xdev` automatically. To build each source file in a directory as a separate program, run `xdev -each *.prg` in the CLANG64 shell.

## DLL modules

On Windows, a program and its modules can share the runtime and DBF work areas. Run the following command from the xDev source directory to build `bin/libxdev.dll` and `bin/libxrdd.dll` and their import libraries.

```sh
make dynamic
```

Build the module without a `Main()` function. xDev exports its functions and procedures. Static functions stay internal. xDev also creates the import library `Invoice.dll.a`.

```sh
xdev --shared Invoice.prg -o Invoice.dll
xdev --dynamic Shell.prg
```

The shell can load a module while it runs.

```prg
nInvoice := ModuleLoad( "Invoice.dll" )
QOut( ModuleCall( nInvoice, "Start" ) )
ModuleUnload( nInvoice )
```

`ModuleLoad()` runs the module's `INIT PROCEDURE`. `ModuleUnload()` runs its `EXIT PROCEDURE`. You can also link the module at build time with `xdev --dynamic Shell.prg Invoice.dll.a`. The shell can then call the module's exported functions by name.

Keep the module next to the executable and keep the xDev `bin` directory on `PATH`. Build the module and runtime with the same xDev version. See `examples/plugin` in the xDev source tree for a shell with two modules.

- A module cannot unload itself.
- `ModuleUnload()` returns `.F.` if a registered class uses code from the module.
- After unloading a module, discard its code blocks, function addresses and any error handler it set.
- The runtime and RDD libraries are shared. Other user libraries have their own state in each module.
