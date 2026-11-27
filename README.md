# QLvi for Sinclair QL

QLvi is a vi-style editor that performs well on an unexpanded Sinclair QL.
It is an independent implementation written in native Motorola 68000 assembly
for QDOS and SMSQ/E. It runs on a stock 128 KB machine and adapts its window
to larger displays when the operating system reports extended display limits.

## Install and run

Transfer `qlvi` with a tool that reads the 30-byte QDOS transfer header and
restores the native executable metadata. The header specifies file type 1
and 1,280 bytes of dataspace.

On stock QDOS, run the executable and enter the filename at the `File:` prompt.

```basic
EXEC_W mdv1_qlvi
```

Use Left and Right to move within the filename, Backspace or Ctrl-Left to
erase, Enter to open it, and Esc to cancel.

On SMSQ/E or with Toolkit II, you can pass the filename directly.

```basic
EXEC_W win1_qlvi;"win1_notes_txt"
```

Use a full device-prefixed path, or a relative filename when `DATA_USE`
is configured. To run QLvi or open a file over SNL, use its device prefix
with the SNL driver installed.

## Resident SuperBASIC command

Transfer `qlvi_rext` as a raw binary and `qlvi` as a native QDOS executable.
Load the extension once per boot. On stock QDOS, use:

```basic
base=RESPR(638)
LBYTES mdv1_qlvi_rext,base
CALL base
QLVI mdv1_notes_txt
```

With Toolkit II enabled, use `LRESPR` to load and initialize the extension.

```basic
LRESPR win1_qlvi_rext
QLVI_USE "win1_qlvi"
QLVI win1_notes_txt
```

`QLVI_USE` sets the full path of the editor executable. The default is
`mdv1_qlvi`. The executable, extension, and document can be on different
devices. Quote filenames containing spaces, as in
`QLVI "win1_My Notes_txt"`. With no filename, `QLVI` opens the filename
prompt. SuperBASIC resumes when you exit the editor.

## Edit a file

QLvi starts in command mode. Press `i` to insert text and Esc to return to
command mode. To save and exit, type `:wq` and press Enter.

| Keys | Action |
| --- | --- |
| `h`, `j`, `k`, `l` or arrow keys | Move left, down, up, or right |
| `0`, `^`, `$` | Move to the start, first nonblank character, or end of the line |
| `w`, `b`, `e` | Move to the next word, previous word, or end of a word |
| `gg`, `G`, `nG` | Go to the first, last, or numbered line |
| Ctrl-F / Ctrl-B, Ctrl-D / Ctrl-U | Scroll forward or backward by a full or half page |
| `i`, `I`, `a`, `A` | Insert at the cursor or first nonblank character, or append after the cursor or at the end of the line |
| `o`, `O` | Open a line below or above and enter insert mode |
| `r`, `R` | Replace one character or enter replace mode |
| `x`, `X` | Delete the character under or before the cursor |
| `dd`, `D`, `J` | Delete a line, delete to the end of the line, or join with the next line |
| `dw`, `cw`, `C` | Delete a word, change a word, or change to the end of the line |
| `yy`, `Y` | Yank the current line |
| `p`, `P` | Paste after or before the cursor, or below or above the current line for linewise text |
| `u`, `.` | Undo the last change or repeat it |
| `:w`, `:w filename` | Save the current file or write a copy to a new destination |
| `:q`, `:q!` | Quit an unmodified buffer or discard changes and quit |
| `:wq`, `ZZ` | Save and quit, or save if modified and quit |

Press Enter to run a colon command. Counts work with commands such as
`10j`, `5dd`, and `3yy`. In insert and replace mode, use Backspace or
Ctrl-Left to erase typed text.

If the named file does not exist, QLvi opens an empty buffer and shows
`[New File]`. Use `:w` to create it explicitly, even when the buffer is
empty. An empty buffer cannot overwrite an existing file. Use `ZZ` or
`:q!` to leave an empty new buffer without creating a file. When writing
a copy with `:w filename`, choose a destination that does not exist.

## Build with Talent/Quanta Assembler Workbench 2.02

Transfer both assembly sources as plain text. Use an expanded-memory
emulator for Workbench. Substitute your own device prefix as needed.

### Assemble the executable

```text
Cmd> heap &12288
Cmd> asm <start> mdv1_
Asm> in mdv1_qlvi_asm
Cmd> sexec mdv1_qlvi <start> <last-word> &1280
```

Use the hexadecimal start address reported by `heap`. Subtract two from
the reported assembly end address to get `<last-word>`. Preserve the QDOS
executable metadata when copying the resulting file.

### Assemble the resident extension

```text
Cmd> heap &4096
Cmd> asm <start> mdv1_
Asm> in mdv1_qlvi_rext_asm
Cmd> sbytes mdv1_qlvi_rext <start> <end>
```

Use the reported assembly end address for `<end>`. The current build is
638 bytes. If you change the source and the size changes, use the new size
in the `RESPR` call.

## License

QLvi is licensed under the BSD 2-Clause License. See [LICENSE.md](LICENSE.md).
