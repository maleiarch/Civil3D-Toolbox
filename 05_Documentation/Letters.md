# Letters (`LETTERS`)

Places what you type as single-line text in model space, from left to right, starting at a point you pick.

To load the plugin, see [Loading the plugins](LoadingPlugins.md).

> **How this page was written:** the source code is not in this repository. The behavior below was read from the code inside `Letters.dll` 1.0.0, without running it. Points marked **To confirm** need a check in Civil 3D 2027.

## Place letters

1. Set the text height with the system variable `TEXTSIZE`.
2. Run `LETTERS`.
3. At `Pick the start point:`, pick or type a point.
4. At `Type a letter (Enter to finish):`, type a letter and press Enter. The text is placed and the prompt returns.
5. Repeat for each letter. Press Enter without typing anything to finish.

Pressing Esc also ends the command. Text already placed stays in the drawing.

## How the text is placed

| Setting | Behavior |
| --- | --- |
| Case | Always uppercase: `a` becomes `A`. |
| Height | The value of `TEXTSIZE` when the command starts. |
| Spacing | Each entry moves the next one along X by 1.5 × the text height for each character typed. |
| Direction | Along the X axis of the current UCS. |
| Space | Always model space. |
| Objects | One text object for each entry. |

With a text height of 2.5, for example, each new letter starts 3.75 units after the previous one.

You can type several characters at once, such as `AB`. They become one text object.

## Cautions

- **Space works like Enter.** You can't type a phrase with spaces, and pressing Space on an empty prompt ends the command.
- **Work in the Model tab.** From a layout, the text still goes to model space, at the coordinates you picked on the layout.
- **Spacing does not follow letter width.** Narrow letters such as `I` leave larger gaps, and wide fonts may overlap.
- **There are no prompts for height, rotation or style.** Set them before you start, or edit the text afterwards.

> **To confirm:**
> - The text uses the current layer and the current text style.
> - One `UNDO` removes everything placed by one run of the command.
