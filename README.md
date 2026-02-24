# PSD Thumbnails in Linux

<img width="1052" height="1171" alt="image" src="https://github.com/user-attachments/assets/ef555f26-7a60-4271-90d8-ade25057afb1" />


Enable `.psd` previews in Nemo on Linux using `ffmpeg`.

## What this does

- Installs a thumbnailer script to `~/.local/bin/psd-thumbnailer`
- Registers a Nemo-compatible thumbnailer entry in `~/.local/share/thumbnailers/`
- Clears thumbnail cache so previews regenerate

## Requirements

- Nemo
- `ffmpeg`
- `python3`

## Install

```bash
git clone https://github.com/<your-user>/psd-thumbnails-linux.git
cd psd-thumbnails-linux
chmod +x install.sh
./install.sh
```

Then restart Nemo:

```bash
nemo -q
```

Reopen Nemo and view a folder containing `.psd` files.

## Files

- `psd-thumbnailer`: Converts PSD file URI into a preview image
- `psd-ffmpeg.thumbnailer`: Thumbnailer desktop entry template
- `install.sh`: Installs everything into user-local paths

## Uninstall

```bash
rm -f ~/.local/bin/psd-thumbnailer
rm -f ~/.local/share/thumbnailers/psd-ffmpeg.thumbnailer
rm -rf ~/.cache/thumbnails/*
```
