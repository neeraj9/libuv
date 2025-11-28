# Working with VSCode

There are two files which will help in rapid development and cmake commands directly from
within vscode: (a) `.vscode/c_cpp_properties.json`, (b) `.vscode/settings.json`.

When you use "Ctrl+Shift+p" and type "CMake reconfigure" or "CMake build" or "CMake configure",
then CMake will work according to your settings.

Cange the folder as per your development setup.
Note that for me `d:/code/installed/debug` is the folder
where all of my dependencies are installed for debug build type. 

```json [file=c_cpp_properties.json]
{
    "configurations": [
        {
            "name": "win32-msvc-x64",
            "includePath": [
                "${workspaceFolder}/include/**",
                "${workspaceFolder}/**",
                "d:/code/installed/debug/include"
            ],
            "intelliSenseMode": "msvc-x64",
            "compilerPath": "C:\\Program Files\\Microsoft Visual Studio\\2022\\Community\\VC\\Tools\\MSVC\\14.44.35207\\bin\\Hostx64\\x64\\cl.exe",
            "cStandard": "c17",
            "cppStandard": "c++17"
        }
    ],
    "version": 4
}
```

Change the folder path as per your setup. Note that for me `d:/code/installed/debug` is the folder
where all of my dependencies are installed for debug build type.

```json [file=settings.json]
{
    "cmake.configureArgs": [
        "-DCMAKE_MSVC_RUNTIME_LIBRARY=MultiThreadedDebug",
        "-DCMAKE_C_FLAGS_DEBUG=/MTd /Od /Zi",
        "-DCMAKE_BUILD_TYPE=Debug",
        "-DBUILD_SHARED_LIBS=OFF",
        "-DLIBUV_LINK_MIMALLOC=ON",
        "-DCMAKE_PREFIX_PATH=d:/code/installed/debug",
        "-DCMAKE_INSTALL_PREFIX=d:/code/installed/debug"
    ],
    "cmake.buildArgs": [
        "--verbose"
    ],
    "C_Cpp.default.defines": [
        "LIBUV_LINK_MIMALLOC"
    ],
    "files.associations": {
        ".env*": "plaintext",
        "mimalloc.h": "c",
        "internal.h": "c",
        "aix.h": "c",
        "uv-common.h": "c",
        "uv.h": "c",
        "malloc.h": "c",
        "string.h": "c"
    }
}
```