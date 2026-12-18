<p align="center">
  <img src="./icon.svg" alt="Ubuntu" width="64" height="64">
</p>

<h1 align="center">NoctNode Ubuntu</h1>

<p align="center">在 Linux 中编译 C 和 C++ 项目，使用 Git 管理代码，用 tmux 保留长时间运行的 CPU 任务。</p>

| 环境 | 说明 |
| --- | --- |
| 镜像版本 | `24.04-py312-r1` |
| 运行平台 | Ubuntu 24.04 · x86-64 · CPU |
| 编译工具 | GCC · G++ · Make · CMake · pkg-config |
| 常用工具 | Git · SSH · curl · rsync · tmux · nano |
| 脚本环境 | Python 3.12 · pip · venv |

创建实例时选择 **CPU** 套餐，在「预装环境与应用」中选择 **Ubuntu**，核对上表中的版本。实例运行后，打开网页终端或通过 SSH 登录。

## 编译一个 C++ 程序

下面的示例会在数据盘上创建独立目录，编译和运行过程无需联网。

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

应看到 `Hello from Ubuntu!` 和项目所在的目录。用 `nano main.cpp` 修改程序后，重新执行编译和运行命令即可。

## 断开终端后保留任务

运行 `tmux new -s work`，在新会话中启动任务。按 **Ctrl+B**，松开后按 **D** 离开会话。重新登录后，运行 `tmux attach -t work` 回到原会话。

## 常见问题

**自己的项目使用 CMake？** 进入包含 `CMakeLists.txt` 的目录，依次运行 `cmake -S . -B build` 和 `cmake --build build`。

**需要 CUDA？** 这个模板使用 CPU。开发 GPU 程序时请选择 GPU 套餐和 CUDA 模板。这里是容器环境，依赖 systemd 启动的软件可能需要改用前台启动命令。

> 请将文件保存在 `/home/work`，销毁实例前先备份到实例外。关闭终端后，运行中的实例仍会计费。
