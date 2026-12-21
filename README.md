dotfiles
========

This is my dotfiles repo to quickly clone and get started on a new computer and to hold my settings in case I lose anything or my computer dies. 

I have multiple computers and currently use both Void Linux (independent distro, with runit init) and antiX Linux (Debian-derived and optimized for older machines, with runit as init). 

## Environment

* [Void Linux](https://voidlinux.org) distro 
* [antiX Linux](https://antixlinux.com/) distro
* [i3 window manager](https://i3wm.org/)
* [Fish shell](https://fishshell.com/) 
* [Dvorak](https://en.wikipedia.org/wiki/Dvorak_keyboard_layout) keyboard layout
* [Vim classic](https://vim-classic.org/) - non-slopped version of Vim
* [ulauncher](https://ulauncher.io) for app launching 
* [Kitty](https://sw.kovidgoyal.net/kitty/) terminal (i3 binding: Ctrl-Enter)
* [Files](https://apps.gnome.org/Nautilus/) i prefer the nautilus file manager (i3 binding: Ctrl-N)
* Firefox browser (http) and amfora client (gemini)

![Void Linux with i3](void.jpg)  
*Void linux on dell xps 13 with i3 window manager. on left: fastfetch on top, neovim below, both in kitty terminal. on right, Falkon browser. bottom bar is polybar.*  

![antiX running on 11-yr old macbook air](antix-screenshot.jpg)  
*antiX Linux running on an 11 yr old macbook air, showing i3 window manager with fastfetch and vim classic in kitty terminal, and falkon browser. bottom bar is polybar.*

![Screenshot](screenshot.png)  
*Screenshot of Terminology terminal, showing an earlier version of this document being edited, with :Goyo focuswriter on*

### Void

Void runs fast on laptop, desktop and even a generation 1 raspberry pi, a testament to its flexibility, efficiency and stability. Void has its own repos. "Stable rolling release." runit init system. Audio usually needs to be setup, along with chrony for time/date sync.

### antiX

Easier setup, nearly no consultation with a manual needed. Debian repository access. runit init system. May take an extra step or two to set up audio. Uses standard debian repos.

### Fish Shell notes

* Autocomplete on by default. Tab/press right to accept.
* ```fish_config``` to launch web browser to select Terminal fonts, colors, prompts, functions, etc. 
* Built-in syntax highlighting of commands.
* I have vimkeys on in Fish option. Fish shows what mode you are in and works well with autocomplete. Set ```fish_vi_key_bindings``` inside config.fish
* Any newly opened terminal will autostart inside the last used directory. See ```.config/fish/conf.d/starting_dir.fish``` for details.

### Essential command line programs

* vim classic
* ```tldr``` command line helper which lists how to use most command line software. [info](https://tldr.sh/)
* ```vimwiki``` which I use to create and edit a huge personal wiki file for notes, brainstorming, copying down info, listing movies to watch, books I've read, etc etc. [info](https://opensource.com/article/18/6/vimwiki-gitlab-notes)
* ```pyradio``` which I use to stream music. See [my article](https://opensource.com/article/19/11/pyradio).
* ```git``` version control system. I use GitHub, Tildegit and [Keybase Git](https://keybase.io/blog/encrypted-git-for-everyone).
* ```vpm``` - the "void package manager" which wraps around xbps, on Void Linux.

### PATH

The PATH tells your computer where your custom software is located, so that you can launch it by typing its name instead of having to execute it from its specific directory. *(i.e. You can type ```my-program``` instead of ```./my-program.sh``` for example.*

In fish, you add to your PATH in `config.fish`, located at ```~/.config/fish/config.fish```, not in your bashrc or `.bash_profile.` Custom programs can be placed in the bin folder, which is in the path.

## Aliases / Fish Functions
Rather than bash aliases, fish shell uses functions, stored in ```~/.config/fish/functions/```

## Config files
The config files in this repo are inside config, but should be titled .config with the dot and located at `~/.config`. 

## Vim

I use vim-plug for managing plugins.

In 2026 I switched to the non-slop [Vim classic](https://vim-classic.org/) as my editor of choice.

### Plug-ins

I'm using vim-plug. To add a plugin run ```:PlugInstall``` and it downloads into the proper folder.

* [Goyo](https://github.com/junegunn/goyo.vim) - minimalist writing app. ```:Goyo``` to toggle it on/off.
* [Vimwiki](https://vimwiki.github.io/) - a vim-based personal wiki / knowledge repository. I use this extensively but it's for internal use only on my own machine. ```\ww``` (aka 'leader-w-w') to turn on, or my shortcut function ```vimwiki``` to jump into it.
* [vim-sensible](https://www.vim.org/scripts/script.php?script_id=4391) - provides sensible basic defaults in vim. Includes: backspace in insert mode, begin search while typing out match string, make whitespace prettier, show at least one line above cursor, autoload file changes, improve finding matching open and close tags

### lxdm

lxdm is the default display manager on Void, though can be switched. To edit the login display, run ```sudo lxdm-config```.

## TLDR

Can't remember how to do something in the terminal but know the name of the app? Then use **TLDR**.

Example: ```tldr ls```

Lists the most common uses for a command.

## Dvorak-specific

### i3

i3 is a nice window manager but there's a trick to configuring it for use on Dvorak. I compiled a short [walkthrough to setup i3 with Dvorak](https://gist.github.com/lee2sman/716c73e1fb7d5979d98fb6ad325a3ab2). My config file is in i3 directory. Adds keyboard volume controls, muting, tap to click, Dvorak.

### /etc/X11/xorg.conf.d/dvorak.conf

My Dvorak input settings and remapping of caps-lock to escape are here for Void.
