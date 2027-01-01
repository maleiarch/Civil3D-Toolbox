# Loading the plugins

Both plugins are in [06_Releases](../06_Releases) and load the same way.

| File | Command | Guide |
| --- | --- | --- |
| `BatchCleanup.dll` | `BATCHCLEAN` | [Batch Cleanup](BatchCleanup.md) |
| `Letters.dll` | `LETTERS` | [Letters](Letters.md) |

## Requirements

- Autodesk Civil 3D 2027 on 64-bit Windows.
- .NET 10. Both DLLs are built for it, and [Autodesk lists .NET 10 for AutoCAD 2027](https://help.autodesk.com/cloudhelp/2027/ENU/AutoCAD-Customization/files/GUID-A6C680F2-DE2E-418A-A182-E4884073338A.htm). The 2025 and 2026 releases use .NET 8, so don't expect the plugins to load there.

> **To confirm:** `Letters.dll` was built against version 25.0 of the AutoCAD libraries, while `BatchCleanup.dll` was built against 26.0. Check that `LETTERS` loads and runs in Civil 3D 2027.

## Load with NETLOAD

1. Copy the DLL to a folder on your computer.
2. If you downloaded it, right-click the file, choose **Properties**, select **Unblock** if it is shown, and click **OK**.
3. In Civil 3D, run `NETLOAD` and select the DLL.
4. If Civil 3D asks whether to load the file, check that the name and folder are the ones you expect before you accept.
5. Run the command: `BATCHCLEAN` or `LETTERS`.

`BatchCleanup.dll` writes `BatchCleanup loaded. Type BATCHCLEAN.` on the command line when it loads. `Letters.dll` shows no message.

`NETLOAD` lasts for the current session. Load the DLL again after you restart Civil 3D.

To avoid the security question, add the folder under **Options > Files > Trusted Locations**. Only trust a folder whose contents you control.

## If it does not load

| Problem | What to try |
| --- | --- |
| `NETLOAD` reports that it can't load the file | Unblock the file (step 2) and check that you are using Civil 3D 2027. |
| `Unknown command` | The DLL is not loaded in this session. Run `NETLOAD` again. |
| You replaced the DLL but see the old behavior | Restart Civil 3D. A loaded DLL stays in memory until it closes. |
