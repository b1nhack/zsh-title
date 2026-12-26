# zsh-title

[简体中文](README.zh-CN.md)

Updates the terminal window or tab title in interactive zsh 5.1+.

| When | Title | Example |
| --- | --- | --- |
| At the prompt | Current directory | `~/work/zsh-title` |
| In a deep directory | Last three path components | `…/work/app/src` |
| While a command runs | Command line, including arguments | `vim README.md` |

If a program changes the title, the next prompt restores the directory.
Avoid typing secrets as command arguments: they can appear in the title.

## Install

Choose one method, then open a new shell.

### Manual

Clone the repository:

```zsh
git clone https://github.com/b1nhack/zsh-title.git ~/.config/zsh/plugins/zsh-title
```

Add this line to `~/.zshrc`:

```zsh
source ~/.config/zsh/plugins/zsh-title/zsh-title.plugin.zsh
```

### Plugin managers

Add the line for your plugin manager to `~/.zshrc`:

| Manager | Configuration |
| --- | --- |
| Zinit | `zinit light b1nhack/zsh-title` |
| zplug | `zplug "b1nhack/zsh-title"` |

## Disable

Run `zsh-title-unload` to restore the directory title and stop updates in the current shell. To disable the plugin permanently, remove its line from `~/.zshrc`.

## Compatibility

The plugin uses OSC 0 to update both the window and icon titles so WezTerm tabs don't keep showing `Mail` after NeoMutt exits.

Other title hooks can overwrite the title. In kitty, add `no-title` to `shell_integration` in `kitty.conf` if you want this plugin to manage titles. With Oh My Zsh, set `DISABLE_AUTO_TITLE=true` before loading it.

Adapted from [kitty’s zsh integration](https://github.com/kovidgoyal/kitty/blob/master/shell-integration/zsh/kitty-integration), © Kovid Goyal. [GPL-3.0](LICENSE).
