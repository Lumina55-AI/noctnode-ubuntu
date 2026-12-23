<p align="center">
  <img src="./icon.svg" alt="Ubuntu" width="64" height="64">
</p>

<h1 align="center">NoctNode Ubuntu</h1>

<p align="center">Compile C and C++ projects on Ubuntu 24.04 or 22.04 with GCC, CMake, Git, and tmux on a CPU instance.</p>

| Version | Base OS | Python | Toolchain |
| --- | --- | --- | --- |
| `24.04-py312-r3` | Ubuntu 24.04 · x86-64 · CPU | Python 3.12 · pip · venv | GCC/G++, Make, CMake, pkg-config (recommended) |
| `22.04-py310-r2` | Ubuntu 22.04 · x86-64 · CPU | Python 3.10 · pip · venv | GCC/G++, Make, CMake, pkg-config |

Both versions include Git, SSH client, `curl`, `wget`, `rsync`, Vim, nano, `tmux`, `less`, `jq`, `htop`, `file`, `unzip`, `procps`, `iproute2`, and DNS utilities (`dig`). No GPU driver or CUDA Toolkit is installed.

Choose a **CPU** plan. Under **Preinstalled environment**, select **Ubuntu** and pick the version you need from the table above. Once the instance is running, open the web terminal or connect over SSH.

## Compile a C++ program

The example below creates a directory on the data disk and builds offline.

```bash
work=$(mktemp -d /home/work/cpp.XXXXXX)
cd "$work"
cat > main.cpp <<'CPP'
#include <iostream>

int main() {
    std::cout << "Hello from Ubuntu!" << std::endl;
}
CPP
g++ -std=c++20 -O2 main.cpp -o hello
./hello
pwd
```

Expect `Hello from Ubuntu!` followed by the project directory path. Edit `main.cpp` with `nano` or `vim` and rebuild as needed.

## Keep tasks running after disconnecting

Start a session with `tmux new -s work`, launch your task, then press **Ctrl+B** followed by **D** to detach. After reconnecting, run `tmux attach -t work`.

## Troubleshooting

**Using CMake for your own project?** Run `cmake -S . -B build` and `cmake --build build` in the directory containing `CMakeLists.txt`.

**Installing Python packages?** Create a virtual environment in your project directory (`python -m venv .venv && source .venv/bin/activate`), then use `python -m pip install`.

**Need CUDA or `systemd`?** This is a CPU container image. Choose a GPU plan and the CUDA template for GPU compilation. Software that expects `systemd` should be started in the foreground (or inside `tmux`).

> Save your work in `/home/work` and back it up outside the instance before destroying it. Closing the terminal leaves the instance running and billable.
