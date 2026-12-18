<p align="center">
  <img src="./icon.svg" alt="Ubuntu" width="64" height="64">
</p>

<h1 align="center">NoctNode Ubuntu</h1>

<p align="center">Build native Linux projects, work with Git and keep long CPU jobs running in tmux.</p>

| Environment | Details |
| --- | --- |
| Version | `24.04-py312-r1` |
| Platform | Ubuntu 24.04 · x86-64 · CPU |
| Compiler | GCC · G++ · Make · CMake · pkg-config |
| Tools | Git · SSH · curl · rsync · tmux · nano |
| Python | Python 3.12 · pip · venv |

Choose a **CPU** plan. Under **Preinstalled environment**, select **Ubuntu** and check the version above. Open the web terminal or connect over SSH when the instance is running.

## Build a C++ program

Run this example in a fresh directory on the data disk. It builds and runs without downloading dependencies.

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

Expect `Hello from Ubuntu!` and the project directory. To edit the program use `nano main.cpp`, then repeat the compile and run commands.

## Keep a task running after disconnecting

Run `tmux new -s work` and start your command inside the new session. Press **Ctrl+B**, release both keys, then press **D** to detach. After reconnecting, run `tmux attach -t work`.

## Troubleshooting

**Using a CMake project?** From the directory containing `CMakeLists.txt`, run `cmake -S . -B build` and then `cmake --build build`.

**Looking for CUDA?** This environment runs on CPU. For GPU development, select a GPU plan and the CUDA template. This is a container environment, so software that expects a booted system with systemd may require a different start command.

> Keep your files in `/home/work` and back them up outside the instance before destroying it. Closing a terminal does not stop billing for a running instance.
