# notepad

A one-file browser notepad. It uses a Courier font, follows your system's light/dark mode, and saves your text in the browser's localStorage as you type, so it's still there after a refresh.

## Install

```sh
git clone https://github.com/slvtrs/notepad.git ~/.config/notepad
~/.config/notepad/install.sh
source ~/.zshrc
```

The install script adds these aliases to `~/.zshrc`:

| Alias | What it does |
| --- | --- |
| `notepad` | Opens the notepad in a [cmux](https://cmux.dev) browser split |
| `sublnotepad` | Opens `notepad.html` in Sublime Text (needs the `subl` command) |
| `chromenotepad` | Opens the notepad in your default web browser |
| `webnotepad` | Same as `chromenotepad` |

You can run `install.sh` again at any time. It replaces its own block in `~/.zshrc` and doesn't add duplicates. If you clone the repo somewhere else, the aliases point to wherever it is.

To add them by hand instead, put these lines in `~/.zshrc` (change the path if you cloned it elsewhere):

```sh
alias notepad="cmux browser open 'file://$HOME/.config/notepad/notepad.html'"
alias sublnotepad="subl '$HOME/.config/notepad/notepad.html'"
alias chromenotepad="$HOME/.config/notepad/open-in-browser.sh"
alias webnotepad="$HOME/.config/notepad/open-in-browser.sh"
```

You can also open `notepad.html` directly in any browser.

`open-in-browser.sh` asks macOS which app opens web links and uses that app, instead of whichever app opens `.html` files. That's because `.html` files are often set to open in a text editor.

## Notes

- Your notes are saved in each browser's localStorage, not in this repo. They aren't synced between browsers or computers.
- Every browser keeps its own copy, so cmux and each of your other browsers has its own separate note.
- Clearing a browser's site data deletes the note saved in that browser.
- It needs a `file://` path, not a `data:` URL, because browsers block localStorage on `data:` URLs.
