# Neovim 配置

个人 Lua 配置。`init.lua` 设置 Leader 键并启动插件管理器。`lua/config/lazy.lua` 安装和配置 `lazy.nvim`，`lua/plugins/` 保存各插件的配置。

## 在另一台机器上使用

1. 安装 Neovim 0.10 或更新版本。请将 `git`、`fzf` 和 `rg` 加入 `PATH`。Windows 上建议使用 `fzf` 0.52.1 或更新版本。安装 `fd` 后，文件搜索会优先使用它。
2. 把此仓库克隆或链接到 Neovim 的配置目录。macOS、Linux 和 WSL 默认是 `~/.config/nvim`，原生 Windows 默认是 `%LOCALAPPDATA%\nvim`。如果路径有自定义，在 Neovim 里用 `:echo stdpath('config')` 确认。
3. 启动 `nvim`。首次启动需要联网下载插件。已有插件时，可以用 `:Lazy restore` 恢复到 `lazy-lock.json` 记录的版本。

## HIK 内网模式

在公司电脑首次启动前，将 [local.example.lua](local.example.lua) 复制为与 `init.lua` 同级的 `local.lua`。原生 Windows 默认位于 `%LOCALAPPDATA%\nvim\local.lua`。

将 `HIK` 改为 `true`，取消 `github_prefix` 的注释并填入实际可访问的 GitHub 代理地址，例如 `https://hikhub.com`。地址可以包含路径前缀。插件声明使用 `owner/repo` 格式，启动时安装 `lazy.nvim` 和后续安装、更新插件都会使用这个地址。

默认 `HIK = false`，使用 GitHub。每个代理地址有自己的插件目录，模式之间共用 `lazy-lock.json`。`local.lua` 已加入 Git 忽略规则。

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
