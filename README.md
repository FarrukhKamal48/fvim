## Install Neovim 0.11

You can install Neovim with your package manager e.g. brew, apt, pacman etc.. but remember that when you update your packages Neovim may be upgraded to a newer version.

If you would like to make sure Neovim only updates when you want it to than I recommend installing from source:

**NOTE** Verify the required [build prerequisites](https://github.com/neovim/neovim/wiki/Building-Neovim#build-prerequisites) for your system.

```sh
git clone https://github.com/neovim/neovim.git
cd neovim
git checkout release-0.11
make CMAKE_BUILD_TYPE=Release
sudo make install
```

## Install the config

Make sure to remove or backup your current `nvim` directory

```sh
git clone git@github.com:FarrukhKamal48/vscode-with-nvim.git ~/.config/nvim
```

Run `nvim` and wait for the plugins to be installed

**NOTE** (You will notice treesitter pulling in a bunch of parsers the next time you open Neovim)

**NOTE** Checkout this file for some predefined keymaps: [keymaps](https://github.com/FarrukhKamal48/vscode-with-nvim/blob/main/lua/keymaps.lua)

## Get healthy

Open `nvim` and enter the following:

```
:checkhealth
```

### Fixing Clipboard
You'll probably notice you don't have support for copy/paste

So let's fix that

First we'll fix copy/paste

- On mac `pbcopy` should be builtin

- On Ubuntu

  ```sh
  sudo apt install xsel # for X11
  sudo apt install wl-clipboard # for wayland
  ```
- On Arch
  ```sh
  sudo pacman -S wl-clipboard # for wayland
  ```

## Fonts

I recommend using the following repo to get a "Nerd Font" (Font that supports icons)

[getnf](https://github.com/ronniedroid/getnf)

## Configuration

### New Plugins
I use `lazy.nvim` as a plugin manager. To add a plugin, create a `lua` file in [plugins](https://github.com/FarrukhKamal48/fvim/tree/main/lua/plugins) directory. That file must return a lua table with atleast a string describing the github repo of said plugin.

Optionally, you can add a `commit`, `event`, `dependencies`

Example
``` lua
return {
    "nvim-lualine/lualine.nvim",
    commit = "221ce6b2d999187044529f49da6554a92f740a96",
    event = { "VimEnter", "InsertEnter", "BufReadPre", "BufAdd", "BufNew", "BufReadPost" },
	dependencies = {
        "nvim-tree/nvim-web-devicons",
    },
    config = function()
        -- you can also provide a config function to run
        -- when the plugin loads
    end,
}
```

