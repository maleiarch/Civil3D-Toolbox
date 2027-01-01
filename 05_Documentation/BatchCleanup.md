# Batch Cleanup (`BATCHCLEAN`)

Purges and audits a list of drawings, one after another, and saves each one over the original file.

To load the plugin, see [Loading the plugins](LoadingPlugins.md).

> **How this page was written:** the source code is not in this repository. The behavior below was read from the code inside `BatchCleanup.dll` 1.0.0, without running it. Points marked **To confirm** depend on how Civil 3D responds and need a check in Civil 3D 2027.

## Before you start

- **Try it on copies first.** The cleaned drawing replaces the original.
- Close the drawings you want to clean. Open ones are skipped.
- Set the system variable `SDI` to 0. Otherwise the run stops with `Set SDI to 0 first.`
- Don't include templates or drawings whose unused styles, layers or blocks you want to keep. The purge removes them.

## Clean a set of drawings

1. Run `BATCHCLEAN`. The **Batch Cleanup** window opens.
2. Click **Add files** or **Add folder**.
3. Leave **Keep a backup of each DWG** selected.
4. Click **Run** and let it finish. Avoid working in Civil 3D meanwhile, because the plugin opens each drawing and runs commands in it.
5. Read the log for lines that start with `SKIPPED`.

## Options

| Option | What it does | Caution |
| --- | --- | --- |
| **Add files** | Adds one or more DWG files. A file already in the list is not added twice. | |
| **Add folder** | Adds every DWG in the folder. | Subfolders are not included. Review the list before you run. |
| **Remove selected** | Takes the selected files off the list. Use Ctrl or Shift to select several. | The files themselves are not deleted. |
| **Keep a backup of each DWG** | Copies each drawing before opening it. Selected by default. | Without it, the plugin keeps no copy of the original. |
| **Run** | Starts the cleanup. The file list and the other options are locked until it ends. | |
| **Cancel** | Stops after the current command. See [Cancel](#cancel). | Drawings already saved stay cleaned. |

## What happens to each drawing

The commands run in this order:

| Step | Command | Times |
| --- | --- | --- |
| Purge styles | `-PURGESTYLES`, all, no confirmation of each item | 3 |
| Purge regapps (registered application names) | `-PURGE`, regapps, no confirmation of each item | 1 |
| Purge all | `-PURGE`, all, no confirmation of each item | 3 |
| Audit | `AUDIT`, fixing the errors it finds | 1 |

Purges repeat because removing one item can leave another unused.

If every step runs without an error, the drawing is saved over the original and closed. If any step reports an error, the drawing is closed **without saving**, and the log says why. In both cases the run continues with the next drawing.

> **To confirm:**
> - The answers sent to `-PURGESTYLES` (`All`, then `No`) match its prompts in Civil 3D 2027, including in other languages.
> - Which DWG version the file is saved in. If you need an older format, check a cleaned copy first.

## Backups

Backups go in the same folder as the drawing, with the date and time added to the name:

```
Road.dwg.20270115_093000.bak
```

To restore one, close the drawing and rename the backup to `Road.dwg`, after moving or renaming the cleaned file.

- Every run makes new backups, and the plugin never deletes them. Check your disk space on large sets.
- If the backup can't be made, the drawing is skipped and not changed.
- A skipped or cancelled drawing can still leave a backup, because the copy is made before the drawing opens.

## Cancel

**Cancel** waits for the command in progress to end. The current drawing is then closed without saving, and the remaining ones are not opened. Drawings that were finished earlier stay cleaned.

You can't close the window during a run. Cancel first.

## Log

The window shows the log and also writes it to your temporary folder (`%TEMP%`):

```
BatchCleanup_20270115_092500.log
```

The time in the name is when the window was opened, so all runs from the same window share one file. The full path is shown when a run ends.

The log lists the steps, not the items purged or the errors that `AUDIT` fixed. `OK` means that no step reported an error.

The last lines give the totals:

```
Finished. Cleaned: 8. Skipped or failed: 1. Not processed: 0.
```

A drawing that was cancelled partway counts as skipped or failed.

| Message | Meaning |
| --- | --- |
| `Add some drawings first.` | The list is empty. |
| `Set SDI to 0 first.` | Set `SDI` to 0 and run again. |
| `already open; close it first` | The drawing is open in this Civil 3D session. |
| `file is read-only` | The file has the Windows read-only attribute. |
| `opened read-only (locked by someone else?)` | Someone else probably has the drawing open. |
| `cancelled, not saved` | You cancelled while this drawing was being cleaned. |
| `not saved.` followed by details | A step failed. The drawing was not changed. |
| `Could not close` | The drawing may still be open in Civil 3D. Close it without saving. |
| `(log file not writable)` | The log is only in the window. Copy it if you need it. |

## If Civil 3D closes during a run

The plugin sets `FILEDIA` and `CMDDIA` to 0 while it works and restores them at the end. If Civil 3D crashes first, file windows may stop appearing. Set `FILEDIA` and `CMDDIA` back to 1.

The drawing in progress may not have been saved. Compare it with its backup.
