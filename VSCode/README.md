<!-- markdownlint-disable MD033 MD041-->
<p align="right">last edit: 2026-12-01</p>
<!-- markdownlint-enable  MD033 MD041-->
<!-- markdownlint-disable MD014-->

# Visual Studio Code

## Flavors of Visual Studio (Code)

### [Visual Studio](https://visualstudio.microsoft.com/downloads/)

- Proprietary IDE developed by Microsoft (only Windows)
- <https://en.wikipedia.org/wiki/Visual_Studio>

### [Visual Studio Code](https://code.visualstudio.com/Download) (VS Code)

- Proprietary (based on open source) code editor (Windows, macOS and Linux)
- Visual Studio Code [Docs](https://code.visualstudio.com/docs),
  [Extensions](https://marketplace.visualstudio.com/VSCode) or [GitHub](https://github.com/microsoft/vscode)
- <https://en.wikipedia.org/wiki/Visual_Studio_Code>
- <https://wiki.archlinux.org/title/Visual_Studio_Code>

### <https://vscode.dev/>

- [Visual Studio Code for the Web](https://code.visualstudio.com/docs/setup/vscode-web) (browser-based version)

### [VSCodium](https://vscodium.com/)

- Open source software binaries (binary builds only) of VS Code (Windows, macOS and Linux)
- Some language extensions developed by Microsoft (for example
  [ms-vscode.cpptools](https://marketplace.visualstudio.com/items?itemName=ms-vscode.cpptools)) now strictly require the
  proprietary Visual Studio Code release to work
- [vscodium-deb-rpm-repo repository](https://gitlab.com/paulcarroty/vscodium-deb-rpm-repo) is "one man show" repo

## Visual Studio Code (VS Code) on Linux

- VS Code docs: [Setting up Visual Studio Code](https://code.visualstudio.com/docs/setup/setup-overview),
  [Visual Studio Code on Linux](https://code.visualstudio.com/docs/setup/linux)
- repository [`/etc/yum.repos.d/vscode.repo`](https://github.com/musinsky/config/blob/master/yum.repos.d/vscode.repo)
  (common for Fedora/RHEL)
- `$ dnf --repo=vscode list --available`
- supported architectures: `aarch64`, `armv7hl`, `x86_64` (platform/distribution: `el8`)
- `code-exploration` ~~(early preview)~~ → `code-insiders` (preview, early access) → **`code`** (stable, weekly)
- `$ dnf install code`
- VS Code requires OpenSSL 3, Fedora 45 (released 2026-11) switched to OpenSSL 4
- `$ dnf install openssl3-libs`

## Extensions

<!-- markdownlint-disable MD038 MD060-->
| `publisher.name` | Description |
| ---------------- | ----------- |
| `ms-vscode.cpptools-extension-pack` | [C/C++ Extension Pack](https://marketplace.visualstudio.com/items?itemName=ms-vscode.cpptools-extension-pack) (of 4 extensions) |
| `  ms-vscode.cpptools`        | [C/C++](https://marketplace.visualstudio.com/items?itemName=ms-vscode.cpptools) |
| `  ms-vscode.cpptools-themes` | [C/C++ Themes](https://marketplace.visualstudio.com/items?itemName=ms-vscode.cpptools-themes) |
| `  ms-vscode.cpp-devtools`    | [C/C++ DevTools](https://marketplace.visualstudio.com/items?itemName=ms-vscode.cpp-devtools) |
| `  ms-vscode.cmake-tools`     | [CMake Tools](https://marketplace.visualstudio.com/items?itemName=ms-vscode.cmake-tools) |
| `ms-vscode.makefile-tools` | [Makefile Tools](https://marketplace.visualstudio.com/items?itemName=ms-vscode.makefile-tools) |
| `ms-vscode-remote.remote-ssh`      | [Remote - SSH](https://marketplace.visualstudio.com/items?itemName=ms-vscode-remote.remote-ssh) |
| `ms-vscode-remote.remote-ssh-edit` | [Remote - SSH: Editing Configuration Files](https://marketplace.visualstudio.com/items?itemName=ms-vscode-remote.remote-ssh-edit) |
| `ms-vscode.remote-explorer`        | [Remote Explorer](https://marketplace.visualstudio.com/items?itemName=ms-vscode.remote-explorer) |
| `DavidAnson.vscode-markdownlint`         | [markdownlint](https://marketplace.visualstudio.com/items?itemName=DavidAnson.vscode-markdownlint) |
| `bierner.markdown-preview-github-styles` | [Markdown Preview Github Styling](https://marketplace.visualstudio.com/items?itemName=bierner.markdown-preview-github-styles) |
| `mkhl.shfmt`           | [shfmt](https://marketplace.visualstudio.com/items?itemName=mkhl.shfmt) |
| `timonwong.shellcheck` | [ShellCheck](https://marketplace.visualstudio.com/items?itemName=timonwong.shellcheck) |
| `esbenp.prettier-vscode` | [Prettier - Code formatter](https://marketplace.visualstudio.com/items?itemName=esbenp.prettier-vscode) |
| `dnut.rewrap-revived` | [Rewrap Revived](https://marketplace.visualstudio.com/items?itemName=dnut.rewrap-revived) |
| `vscode-icons-team.vscode-icons` | [vscode-icons](https://marketplace.visualstudio.com/items?itemName=vscode-icons-team.vscode-icons) |
<!-- markdownlint-enable  MD038 MD060-->

| `publisher.name` | Description |
| ---------------- | ----------- |
| `foxundermoon.shell-format` | [shell-format](https://marketplace.visualstudio.com/items?itemName=foxundermoon.shell-format) (nefunkcne) |
| `jeff-hykin.better-shellscript-syntax` | [Better Shell Syntax](https://marketplace.visualstudio.com/items?itemName=jeff-hykin.better-shellscript-syntax) (zbytocne) |
| `stkb.rewrap` | [Rewrap](https://marketplace.visualstudio.com/items?itemName=stkb.rewrap) (unmaintained) |

> ```bash
> curl -s https://raw.githubusercontent.com/musinsky/config/master/VSCode/extensions.list | xargs -L 1 code --install-extension
> ```
>
> ```bash
> curl -s https://raw.githubusercontent.com/musinsky/config/master/VSCode/extensions.remote.list | xargs -L 1 code --install-extension
> ```

### Extension [C/C++ Themes](https://github.com/microsoft/vscode-cpptools/tree/main/Themes)

- `Visual Studio Light - C++` (2019, prefer), file `ms-vscode.cpptools-themes/themes/cpptools_light_vs_new.json`
- `Visual Studio 2017 Light - C++` (2017, older), file `ms-vscode.cpptools-themes/themes/cpptools_light_vs.json`

## Settings and profiles

- VS Code docs: [User and workspace settings](https://code.visualstudio.com/docs/configure/settings),
[Settings Sync](https://code.visualstudio.com/docs/configure/settings-sync),
[Profiles in Visual Studio Code](https://code.visualstudio.com/docs/configure/profiles)

```bash
# local and remote machine
rm -rf "$HOME/.cache/Microsoft/"        # only one 'DeveloperTools/deviceid' file
rm -rf "$HOME/.cache/vscode-cpptools/"  # [extension] very large dir
rm -rf "$HOME/.local/share/CMakeTools/" # [extension] only log files

rm -rf "$HOME/.dotnet/" "$HOME/.local/share/pki/"   # cryptography

# only on local machine
rm -rf "$HOME/.config/Code/"            # user data/config dir ('--user-data-dir')
rm -rf "$HOME/.vscode/"                 # dir with user extensions ('--extensions-dir'), AI agent plugins, etc.
rm -rf "$HOME/.vscode-shared/"          # shared data dir

# only on remote machine
rm -rf "$HOME/.vscode-server/"          # dirs: 'cli', 'data' and 'extensions'

# GitHub Copilot
rm -rf "$HOME/.cache/copilot/"
rm -rf "$HOME/.copilot/"
# Anthropic Claude
rm -rf "$HOME/.cache/claude-cli-nodejs/"
rm -rf "$HOME/.claude/"
rm -rf "$HOME/.claude.json"
# OpenAI Codex
rm -rf "$HOME/.codex/"
```

- **`$HOME/.config/Code/User/`** dir with default (built-in) profile
- `$HOME/.config/Code/User/profiles/<profile-id>` dir with other profiles (each profile
  with its own individual settings)

```plain
# Manage > Profiles: Default (Built-in)
#          You can Export any profile as Local file or GitHub gist (or sync via GitHub account)

$HOME/.config/Code/User/settings.json      # Settings
$HOME/.config/Code/User/keybindings.json   # Keyboard shortcuts
$HOME/.config/Code/User/tasks.json         # Tasks
$HOME/.config/Code/User/mcp.json           # MCP Servers (Model Context Protocol)
$HOME/.config/Code/User/snippets/          # Snippets (dir with snippets)
$HOME/.vscode/extensions/extensions.json   # Extensions (list of extensions, not the extensions themselves)
```

- `settings.json` contains only items different from the default settings

> ```bash
> # close VS code
> cp -p "${HOME}/.config/Code/User/settings.json" "${HOME}/.config/Code/User/settings.json.$(date +%F_%T)"
> curl -o "${HOME}/.config/Code/User/settings.json" https://raw.githubusercontent.com/musinsky/config/master/VSCode/settings.json
> ```

## C/C++ Configuration in VS Code

- <https://github.com/musinsky/config/tree/master/VSCode/C_Cpp_Configuration>

> ```bash
> cp -p .vscode/c_cpp_properties.json .vscode/c_cpp_properties.json.$(date +%F_%T)
> curl --create-dirs -o .vscode/c_cpp_properties.json https://raw.githubusercontent.com/musinsky/config/master/VSCode/c_cpp_properties.json
> ```

## Notes

- VS Code docs:
  [Keyboard Shortcuts reference](https://code.visualstudio.com/docs/configure/keybindings#_keyboard-shortcuts-reference)
  (file [keyboard-shortcuts-linux.pdf](https://code.visualstudio.com/shortcuts/keyboard-shortcuts-linux.pdf))  
  Help > Keyboard Shortcut Reference (Ctrl+K Ctrl+R)

- Default fonts in VS Code: `'Droid Sans Mono', monospace`
  - [Droid Sans Mono](https://www.programmingfonts.org/#droid-sans) - default (if installed), package `google-droid-sans-mono-fonts`
  - [Noto Sans Mono](https://www.programmingfonts.org/#noto) - default Fedora system `monospace` font, package `google-noto-sans-mono-vf-fonts`
    - [Adwaita Mono](https://www.programmingfonts.org/#adwaita-mono) - default GNOME monospace font, package `adwaita-mono-fonts`
    - [Roboto Mono](https://www.programmingfonts.org/#roboto) - personal prefer font, package `google-roboto-mono-fonts`

```plain
$ code --transient   # Run with temporary data and extension directories, as if launched for the first time
State is temporarily stored. Relaunch this state with:
   code --user-data-dir         "/tmp/vscode-aSOZ8baG/data"
        --extensions-dir        "/tmp/vscode-aSOZ8baG/extensions"
        --shared-data-dir       "/tmp/vscode-aSOZ8baG/shared"
        --agent-plugins-dir     "/tmp/vscode-aSOZ8baG/agent-plugins"
        --agents-user-data-dir  "/tmp/vscode-aSOZ8baG/agents-data"
        --agents-extensions-dir "/tmp/vscode-aSOZ8baG/agents-extensions"
```

```plain
$ code --install-extension ms-vscode-remote.remote-ssh \
       --install-extension ms-vscode.remote-explorer

$ code --list-extensions > extensions.list
$ cat extensions.list | xargs -L 1 code --install-extension
```

- Check environments on remote SSH (VS Code server). Note that IntelliSense and Terminal
  use different environments.

```plain
$ ps -ef | grep vscode-server   # on remote host
$ cat /proc/<PID>/environ | tr '\0' '\n'
```
