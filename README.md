# migemo-filter.yazi

A Yazi plugin that provides Migemo-based filtering using `cmigemo`.

## Description

This plugin calls `cmigemo` to generate regular expressions from Japanese input and passes them to Yazi's filter mechanism so you can perform Migemo-style searches.

## Installation

You can install plugins from the central repository using `ya`:
```sh
ya pkg add 958/migemo-filter
```

## Usage

Add a keybinding to your `~/.config/yazi/keymap.toml` to open the **filter** prompt. Example (bind to `m`):

```toml
[[mgr.prepend_keymap]]
on   = "m"
run  = "plugin migemo-filter"
desc = "Migemo filter prompt"
```
Press the assigned key to open the prompt, type Japanese text, and the plugin will call `cmigemo` to produce a regular expression and emit it to Yazi's **filter**.

Add a keybinding to your `~/.config/yazi/keymap.toml` to open the **find** prompt. Example (bind to `_`):
```toml
[[mgr.prepend_keymap]]
on   = "_"
run  = "plugin migemo-filter 'find_do \"Migemo find:\"'"
desc = "Migemo find prompt"
```
Press the assigned key to open the prompt, type Japanese text, and the plugin will call `cmigemo` to produce a regular expression and emit it to Yazi's **find**.

## Options

- `cmigemo_cmd` (string): Path to the `cmigemo` executable. Example on Windows: `C:\\cmigemo-default-win64\\cmigemo.exe`.
- `dict` (string): Path to the Migemo dictionary directory or file. If omitted, the `-d` option is not passed to `cmigemo`.

Set options in your `init.lua`, for example:

```lua
require("migemo-filter").setup {
  cmigemo_cmd = "C:\\cmigemo-default-win64\\cmigemo.exe",
  dict = "C:\\cmigemo-default-win64\\dict\\utf-8\\migemo-dict",
}
```

## Troubleshooting

- Prompt does not appear: check your `keymap.toml` entry and restart Yazi.
- `cmigemo` does not run: verify `cmigemo_cmd` path and try running the command manually from PowerShell.
- To inspect the generated regular expression, you can temporarily print the regex in `main.lua`'s `entry` function.

## License

This plugin follows the repository LICENSE. See the `LICENSE` file in this repository for details.
