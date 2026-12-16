# QLvi for Sinclair QL

QLvi is a vi-style editor that performs well on an unexpanded Sinclair QL.
It is an independent implementation written in native Motorola 68000 assembly
for QDOS and SMSQ/E. It runs on a stock 128 KB machine and adapts its window
to larger displays when the operating system reports extended display limits.

QLvi 1.2.3 corrects misleading backup warnings after a failed save.
Mouse wheel scrolling adjusts to the height of the editor window.
The window has a green border and white text on a black background.
The status line shows errors and warnings in red, including failed searches
and attempts to quit with unsaved changes. Prompts and file information
remain white.

## Installation

### Physical Sinclair QL

Download [`qlvi_zip`](https://raw.githubusercontent.com/steve-at-oblique/qlvi/main/qlvi_zip)
and transfer the archive intact to your QL as `win1_qlvi_zip`. Extract it
on the QL with QDOS UnZip so the editor retains its executable metadata.

With Toolkit II and UnZip installed as `win1_unzip`, enter this command
in SuperBASIC to extract both files to `win1_`:

```basic
EW win1_unzip; "-d win1_ win1_qlvi_zip"
```

Adjust the device names and UnZip path to suit your system. The archive
contains both files:

- `qlvi` is the editor executable.
- `qlvi_rext` is the optional [resident SuperBASIC extension](#resident-superbasic-command).

### QL emulator

Download the [`qlvi` binary](https://raw.githubusercontent.com/steve-at-oblique/qlvi/main/qlvi)
with your browser on a PC, Mac, or Raspberry Pi. The download already
includes a 30-byte Q-emuLator-style QDOS file header with the executable
type (1) and 1,408 bytes of data space. The SNL driver reads this header.

You can run `qlvi` as downloaded from the following emulator host drives.

- Q-emuLator and sQLux recognize it in attached host folders.
- SMSQmulator recognizes it through `SFA` drives.
- QPC2 v5 recognizes it through `DOS` drives.

**You do not need to use `SEXEC`.**

### Run QLvi

On SMSQ/E or with Toolkit II, run:

```basic
EXEC_W win1_qlvi; "win1_example_txt"
```

Replace the device and filenames with those appropriate for your system.

On stock QDOS, run the executable and enter the filename at the `File:` prompt.

```basic
EXEC_W mdv1_qlvi
```

Use Left and Right to move within the filename, Backspace or Ctrl-Left to
erase, Enter to open it, and Esc to cancel.

Use a full device-prefixed path, or a relative filename when `DATA_USE`
is configured. To run QLvi or open a file over SNL, use its device prefix
with the SNL driver installed.

## Resident SuperBASIC command

Transfer `qlvi_rext` as a raw binary and `qlvi` as a native QDOS executable.
Load the extension once per boot. On stock QDOS, use:

```basic
base=RESPR(682)
LBYTES mdv1_qlvi_rext,base
CALL base
QLVI_USE "mdv1_qlvi"
QLVI mdv1_notes_txt
```

With Toolkit II enabled, use `LRESPR` to load and initialize the extension.

```basic
LRESPR win1_qlvi_rext
QLVI win1_notes_txt
```

`QLVI_USE` sets the full path of the editor executable. The default is
`win1_qlvi`. For an executable on another drive, set the full path with
`QLVI_USE`. The executable, extension, and document can be on different
devices. Quote filenames containing spaces, as in
`QLVI "win1_My Notes_txt"`. With no filename, `QLVI` opens the filename
prompt. You can also pass a SuperBASIC string variable. The editor opens
its own console, and SuperBASIC resumes when you exit.

Use `QLVI_EXEC` to keep SuperBASIC running while you edit. It accepts the
same filename and window options as `QLVI`.

```basic
QLVI_EXEC "-w 320 -h 180 mdv1_notes_txt"
```

On stock QDOS, press Ctrl+C to move keyboard focus into QLvi and to cycle
back to SuperBASIC. If a command such as `DIR` or `LS` draws over the
editor, switch back and press Ctrl+L to redraw QLvi. When you quit, QLvi
restores the screen it saved at startup, clearing the temporary listing.

## Set the initial window size and position

Put any of `-w` (width), `-h` (height), `-x` (left), and `-y` (top)
before the filename in the same command string. The options take
space-separated decimal pixel values, and the size includes the border.

```basic
EXEC_W win1_qlvi; "-w 640 -h 480 win1_My Notes_txt"
QLVI "-x 40 -y 24 -w 320 -h 180 mdv1_notes_txt"
```

The first example requires a display that fits a 640 × 480 window.
On stock QDOS, use the resident `QLVI` command to pass options.
Omit the filename to open the filename prompt in the requested window.
For a filename that begins with an option token, use a device-prefixed path.

With no options, QLvi uses its usual centered width and full available
height. An omitted width uses the usual automatic width, reduced if
necessary to fit to the right of an explicit X offset. An omitted height
fills the available space below the Y offset. When X or Y is omitted,
the window is centered horizontally or starts at the top, respectively.
Offsets are measured from the top left of the available display area.
An explicit width and the resulting left edge must be even. The window
must fit within the available area and be at least 60 × 24 pixels.
Invalid geometry returns QDOS error `-15` (bad parameter).

## Edit a file

QLvi starts in command mode. Press `i` to insert text and Esc to return to
command mode. To save and exit, type `:wq` and press Enter.

The bottom row shows the filename, line count, and byte count when you
open an existing file. It also displays `-- INSERT --`, `-- REPLACE --`,
command input, and status messages. A `~` marks each unused row below the
document. Long lines scroll horizontally as you move the cursor.

On SMSQ/E, launch QLvi with `-p` to enable Pointer Environment input.
In command mode, each wheel step scrolls one sixth of the visible text rows,
rounded down to a minimum of 1 line and a maximum of 10. The status row
is excluded. The wheel driver must send Alt+Up and Alt+Down. QL Text
supplies `-p` when it starts QLvi.

| Keys | Action |
| --- | --- |
| `h`, `j`, `k`, `l` or arrow keys | Move left, down, up, or right |
| `0`, `^`, `$` | Move to the start, first nonblank character, or end of the line |
| `w`, `b`, `e` | Move to the next word, previous word, or end of a word |
| `1G` or `gg`, `G`, `nG` | Go to the first, last, or numbered line |
| Ctrl-F / Ctrl-B, Ctrl-D / Ctrl-U | Scroll forward or backward by a full or half page |
| Ctrl-L | Redraw the editor window |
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

`cw` replaces the word in place, inserts additional characters if needed,
and removes any leftover original characters when you press Esc. Undo
has one level, and each insert or replace session counts as one change.
`.` reuses the last change's count unless you supply a new one. A linewise
yank or deletion reports the count when it affects more than one line.
Linewise paste reports the number of lines added. An empty register
leaves the buffer unchanged.

If the named file does not exist, QLvi opens an empty buffer and shows
`[New File]`. Use `:w` to create it explicitly, even when the buffer is
empty. An empty buffer cannot overwrite an existing file. Use `ZZ` or
`:q!` to leave an empty new buffer without creating a file. When writing
a copy with `:w filename`, choose a destination that does not exist.
Writing a copy leaves the original buffer's modified status intact.
`:wq` and writes to an alternate name require a nonempty buffer.

QLvi preserves tabs, spaces, and existing LF, CRLF, or CR line endings.
New files use LF. A failed save leaves the editor open. If recovery needs
the backup file, its name appears in the status row.

## Search and navigate

| Keys | Action |
| --- | --- |
| `/pattern`, `?pattern` | Search forward or backward for literal, case-sensitive text |
| `n`, `N` | Repeat in the direction set by the last `/` or `?` search, or in the opposite direction |
| `:noh` | Hide the active search display and keep the saved pattern |
| `:number` | Go to a line, as in `:120` |
| `:e filename`, `:e! filename` | Open another file, with `!` allowing unsaved edits to be discarded |
| Ctrl-G | Show the filename, current line, total lines, and visual column |
| `:set number`, `:set nonumber` | Show or hide line numbers |

Forward wrap reports `search hit BOTTOM, continuing at TOP`. Backward
wrap reports `search hit TOP, continuing at BOTTOM`. An unsuccessful
search reports `Pattern not found`. The status row
shows the active pattern with its `/` or `?` direction prefix. Press Enter
to run a search. Esc cancels entry and hides the active search display,
just like `:noh`. `n` or `N` uses the saved pattern and shows it again. An
empty `/` or `?` search also reuses the saved pattern in that direction.
Patterns can contain up to 67 typed characters. When a status message and
a long pattern share the row, the pattern is shortened on screen to make
room for the message.
Line and column numbers start at 1. Line numbers stay visible when the
text scrolls horizontally.

Save changes before using `:e`, or use `:e!` to discard them when the
new file opens. If opening or reading the new file fails, the current
buffer and its unsaved changes are kept.

## Build with vasmm68k_mot

Use GNU Make and the Motorola syntax version of vasm (tested with 2.0f).
From the repository root, run `make` to build both files. If the assembler
is outside your PATH, use `make VASM=/path/to/vasmm68k_mot`.

| Output | Format | Size for 1.2.3 |
| --- | --- | ---: |
| `qlvi` | QDOS executable with 30-byte inline transfer header | 12,844 bytes |
| `qlvi_rext` | Raw resident extension for LRESPR or LBYTES | 682 bytes |

The editor source emits the header and requests 1,408 bytes of job data
space. The Makefile targets the original MC68000 and enables vasm's
`-opt-size` and `-opt-allbra` optimizations. The four-byte job entry branch
keeps the QDOS signature at offset six. Both sources include `qdos.inc`.

For a byte comparison with the files already in the repository, run
`make check` **before** rebuilding. It assembles both sources in temporary
storage and leaves the existing files untouched. Use `make -B` to force
a rebuild even when the outputs are up to date.

### Verify the QL release archive

After each version bump, run `make check-zip` with the QL-built
`qlvi_zip` in the repository root. This runs `make check` first, then uses
`unzip` to compare the archived `qlvi` with the local build. It accepts
the complete transfer file or the native executable payload without the
30-byte transfer header. It also checks `qlvi_rext` if included.

The check reports a missing archive, missing editor, duplicate binaries
or mismatched contents. It never modifies the archive. A payload match
verifies code identity only. Check native executable metadata on the QL.

## Related Projects

Interested in more software for the Sinclair QL? Visit my [GitHub profile](https://github.com/steve-at-oblique) for a collection of my other QL projects.

## Copyright

Copyright 2026 Steve Jennen. See [LICENSE](LICENSE) for the BSD 2-Clause license.
