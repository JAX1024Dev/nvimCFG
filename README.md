# Neovim 配置

个人 Lua 配置。`init.lua` 设置 Leader 键并启动插件管理器。`lua/config/lazy.lua` 安装和配置 `lazy.nvim`，`lua/plugins/` 保存各插件的配置。

## Windows x64 离线版

从 [GitHub Releases](https://github.com/JAX1024Dev/nvimCFG/releases) 下载文件名含 `HIK-Windows-x64` 的 ZIP，完整解压到可写目录。离线版已启用 HIK，内含 Neovim、锁定的插件、fzf、ripgrep、Universal Ctags、Cscope 和 SVN 命令行工具。

双击解压目录里的 `nvim.cmd` 即可启动。要在项目根目录生成索引，可先在该目录打开 PowerShell，然后运行 `& 'D:\Nvim-HIK\nvim.cmd' .`，路径按实际解压位置调整。用 `Space ff` 查找文件、`Space co` 查看函数列表，使用 `Space ct` 和 `Space cb` 生成项目索引。

启动脚本仅在当前进程中设置环境变量。配置位于 `config/nvim`，插件位于 `plugins`，运行数据写入 `var`。Git 仓库操作需要另行安装 Git。

## 在另一台机器上使用

1. 安装 Neovim 0.10 或更新版本，并将 `fzf` 和 `rg` 加入 `PATH`。Windows 上建议使用 `fzf` 0.52.1 或更新版本。安装 `fd` 后，文件搜索会优先使用它。联网模式还需要 `git`。
2. 把此仓库克隆、解压或链接到 Neovim 的配置目录，使 `init.lua` 位于该目录下。macOS、Linux 和 WSL 默认是 `~/.config/nvim`，原生 Windows 默认是 `%LOCALAPPDATA%\nvim`。如果路径有自定义，在 Neovim 里用 `:echo stdpath('config')` 确认。
3. 联网模式可直接启动 `nvim` 下载插件，也可用 `:Lazy restore` 恢复到 `lazy-lock.json` 记录的版本。公司内网请先完成下面的 HIK 配置。

## HIK 内网模式

HIK 模式从本地目录加载插件。首次启动前，将 [local.example.lua](local.example.lua) 复制为与 `init.lua` 同级的 `local.lua`，并将 `HIK` 设为 `true`。如果已有 `local.lua`，直接修改即可。示例中的路径可换成任意单独用于解压插件的目录。

```lua
return {
  HIK = true,
  hik_plugins_dir = "D:/Tools/nvim-plugins",
}
```

省略 `hik_plugins_dir` 时，使用 `stdpath("data")` 下的 `hik-plugins`，原生 Windows 默认是 `%LOCALAPPDATA%\nvim-data\hik-plugins`。旧版配置可删除 `github_prefix`。实际的 `local.lua` 由 Git 忽略。

下载插件 ZIP 后，将各插件的源码根目录直接放到 `hik_plugins_dir` 下，按表中的目录名重命名。例如解压 `lazy.nvim` 后应能找到 `D:/Tools/nvim-plugins/lazy.nvim/lua/lazy/init.lua`。

| 解压后的目录名 | 对应 `lazy-lock.json` 的源码 ZIP |
| --- | --- |
| `lazy.nvim` | [folke/lazy.nvim](https://github.com/folke/lazy.nvim/archive/85c7ff3711b730b4030d03144f6db6375044ae82.zip) |
| `cscope_maps.nvim` | [dhananjaylatkar/cscope_maps.nvim](https://github.com/dhananjaylatkar/cscope_maps.nvim/archive/bf0b380015e5bf5db4ad7184b9862cda36c6c674.zip) |
| `fzf-lua` | [ibhagwan/fzf-lua](https://github.com/ibhagwan/fzf-lua/archive/ab9617d6f61075aec53d648416d61aa9c0b1f8cf.zip) |
| `lazyvcs.nvim` | [Reddimus/lazyvcs.nvim](https://github.com/Reddimus/lazyvcs.nvim/archive/d4b3b04317efe4500929257266fc3643709a99f2.zip) |
| `neo-tree.nvim` | [nvim-neo-tree/neo-tree.nvim](https://github.com/nvim-neo-tree/neo-tree.nvim/archive/1a14083046d96e88e361d1da00761c40d45012f3.zip) |
| `nui.nvim` | [MunifTanjim/nui.nvim](https://github.com/MunifTanjim/nui.nvim/archive/10fc361835c856ba4233ef5ea135b919bf3dce97.zip) |
| `oil.nvim` | [stevearc/oil.nvim](https://github.com/stevearc/oil.nvim/archive/a4f13bead0adbae0744ed8b9920144c9852e8a0f.zip) |
| `plenary.nvim` | [nvim-lua/plenary.nvim](https://github.com/nvim-lua/plenary.nvim/archive/74b06c6c75e4eeb3108ec01852001636d85a932b.zip) |
| `tagbar` | [preservim/tagbar](https://github.com/preservim/tagbar/archive/07cb8247487208124978daff8e13624667635457.zip) |
| `tokyonight.nvim` | [folke/tokyonight.nvim](https://github.com/folke/tokyonight.nvim/archive/d8e9ca64c0b8e574051f14bf1486ecd12b81de89.zip) |
| `which-key.nvim` | [folke/which-key.nvim](https://github.com/folke/which-key.nvim/archive/3aab2147e74890957785941f0c1ad87d0a44c15a.zip) |

HIK 模式启动和加载插件无需 Git。升级时，手动更换相应的插件目录。也可以在联网电脑准备好整个插件目录，打成一个 ZIP 后带到内网解压。

## 快捷键

[查看快捷键速查图（PNG）](docs/keybindings.png)

在项目目录启动 `nvim`。按空格键（`<Leader>`）稍等，WhichKey 会显示可用快捷键。按空格再按 `f` 可查看 **Find** 分组。

| 快捷键 | 用途 |
| --- | --- |
| `<Leader>ff` | 查找文件 |
| `<Leader>fg` | 搜索项目文本 |
| `<Leader>fb` | 切换已打开的缓冲区 |
| `<Leader>fo` | 用 Oil 打开当前文件所在目录 |
| `<Leader>fe` | 显示或关闭 Neo-tree 文件树 |
| `<Leader>?` | 打开快捷键列表 |

`nvim .` 用 Oil 打开目录。在 Oil 中按 `Enter` 进入文件或子目录，按 `-` 返回上一级。Neo-tree 的文件树会显示 Git 忽略的目录，包括 `DEMO/`。

## 源码导航

在源码根目录启动 `nvim`，按空格再按 `c` 可查看 **Code navigation** 分组。Ctags 生成 `tags`，Cscope 生成 `cscope.out` 及配套索引。两套工具直接扫描源码，无需编译或生成 `compile_commands.json`。新增或移动源码后可以用相同命令重建。

| 快捷键 | 用途 |
| --- | --- |
| `<Leader>ct` | 运行 `:CtagsBuild`，生成或更新 Ctags 索引 |
| `Ctrl-]` | 用 Ctags 跳到光标下符号的标签，`Ctrl-t` 返回 |
| `<Leader>ft` | 用 fzf-lua 搜索 Ctags 标签 |
| `<Leader>cb` | 运行 `:Cs db build`，生成或更新 Cscope 索引 |
| `<Leader>cs` | 查找光标下的 Cscope 符号 |
| `<Leader>cc` | 查找调用当前函数的代码 |
| `<Leader>cd` | 查找当前函数调用的函数 |
| `<Leader>co` | 打开或关闭 Tagbar 代码大纲 |

生成索引需要 Universal Ctags 和 Cscope。macOS 可以用 `brew install universal-ctags cscope`。如果 macOS 优先找到系统自带的 `ctags`，在 `local.lua` 的返回表中添加 `ctags = "/opt/homebrew/bin/ctags"`，路径以实际安装位置为准。原生 Windows 需要将 `ctags.exe` 和 `cscope.exe` 所在目录加入 `PATH`。

Tagbar 使用同一个 Universal Ctags 程序解析当前文件，打开侧边栏前无需生成项目索引。在侧边栏选中函数后按 `Enter` 跳转。

## 版本控制

LazyVCS 在 Neovim 0.11 或更新版本上启用。使用 SVN 时，请将 `svn` 加入 `PATH`。

从工作副本目录打开项目文件后，运行 `:LazyVCS` 查看改动，或用 `:LazyVCS diff open` 并排查看当前文件的差异。
