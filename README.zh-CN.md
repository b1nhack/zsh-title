# zsh-title

[English](README.md)

在交互式 zsh 5.1+ 中更新终端窗口或标签页标题。

| 场景 | 标题 | 示例 |
| --- | --- | --- |
| 等待输入 | 当前目录 | `~/work/zsh-title` |
| 目录较深 | 路径的最后三级 | `…/work/app/src` |
| 命令运行中 | 包含参数的命令行 | `vim README.md` |

如果程序改写了标题，下一次显示提示符时会恢复目录名。
命令参数会出现在标题中，请避免直接在命令行中输入密钥等敏感信息。

## 安装

任选一种方式安装，然后打开新的 shell。

### 手动安装

克隆仓库：

```zsh
git clone https://github.com/b1nhack/zsh-title.git ~/.config/zsh/plugins/zsh-title
```

将以下内容加入 `~/.zshrc`：

```zsh
source ~/.config/zsh/plugins/zsh-title/zsh-title.plugin.zsh
```

### 插件管理器

根据使用的插件管理器，将对应的配置加入 `~/.zshrc`：

| 插件管理器 | 配置 |
| --- | --- |
| Zinit | `zinit light b1nhack/zsh-title` |
| zplug | `zplug "b1nhack/zsh-title"` |

## 停用

运行 `zsh-title-unload` 可将标题恢复为当前目录，并在当前 shell 中停止更新。永久停用请删除 `~/.zshrc` 中对应的配置行。

## 兼容性

插件通过 OSC 0 同时更新窗口标题和图标标题，避免退出 NeoMutt 后 WezTerm 标签页仍显示 `Mail`。

其他标题钩子可能覆盖本插件设置的标题。若希望由本插件管理 kitty 的标题，请在 `kitty.conf` 的 `shell_integration` 中加入 `no-title`。使用 Oh My Zsh 时，请在加载它之前设置 `DISABLE_AUTO_TITLE=true`。

改编自 [kitty 的 zsh 集成](https://github.com/kovidgoyal/kitty/blob/master/shell-integration/zsh/kitty-integration)，© Kovid Goyal。采用 [GPL-3.0](LICENSE) 许可。
