<p align="center">
  <img src="./icon.svg" alt="Ubuntu" width="64" height="64">
</p>

<h1 align="center">NoctNode Ubuntu</h1>

<p align="center">在 Ubuntu 24.04 或 22.04 CPU 实例中编译 C/C++ 项目，使用 Git 管理代码，用 tmux 保留长时间运行的任务。</p>

| 镜像版本 | 基础系统 | 脚本环境 | 编译工具 |
| --- | --- | --- | --- |
| `24.04-py312-r3` | Ubuntu 24.04 · x86-64 · CPU | Python 3.12 · pip · venv | GCC/G++ · Make · CMake · pkg-config（推荐） |
| `22.04-py310-r2` | Ubuntu 22.04 · x86-64 · CPU | Python 3.10 · pip · venv | GCC/G++ · Make · CMake · pkg-config |

两个版本均预装 Git、SSH 客户端、`curl`、`wget`、`rsync`、Vim、nano、`tmux`、`less`、`jq`、`htop`、`file`、`unzip`、`procps`、`iproute2` 和 DNS 工具（`dig`）。不含 GPU 驱动或 CUDA 工具链。

创建实例时选择 **CPU** 套餐，在「预装环境与应用」中选择 **Ubuntu**，并按上表挑选所需版本。实例运行后，打开网页终端或通过 SSH 登录。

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

应看到 `Hello from Ubuntu!` 和项目所在的目录。用 `nano main.cpp` 或 `vim main.cpp` 修改程序后，重新执行编译和运行命令即可。

## 断开终端后保留任务

运行 `tmux new -s work`，在新会话中启动任务。按 **Ctrl+B**，松开后按 **D** 离开会话。重新登录后，运行 `tmux attach -t work` 回到原会话。

## 常见问题

**自己的项目使用 CMake？** 进入包含 `CMakeLists.txt` 的目录，依次运行 `cmake -S . -B build` 和 `cmake --build build`。

**需要安装 Python 依赖？** 在项目目录下创建虚拟环境（`python -m venv .venv && source .venv/bin/activate`），再使用 `python -m pip install`。

**需要 CUDA 或 `systemd`？** 这是 CPU 容器环境。开发 GPU 程序请选择 GPU 套餐和 CUDA 模板；依赖 `systemd` 的服务请改在前台或 `tmux` 中启动。

> 请将文件保存在 `/home/work`，销毁实例前先备份到实例外。关闭终端后，运行中的实例仍会计费。
