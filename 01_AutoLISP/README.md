AutoLISP routines for Civil 3D 2027.

## toolbox_load.lsp

Loads the plugins in `06_Releases`, so you don't need to run `NETLOAD` for each one.

1. In Civil 3D, run `APPLOAD` and load `toolbox_load.lsp`.
2. If it says that the plugin folder was not found, run `TOOLBOXLOAD` and select `BatchCleanup.dll` in `06_Releases`. The folder is remembered.
3. Run `BATCHCLEAN` or `LETTERS`.

To load it every time Civil 3D starts, add it to the Startup Suite in the `APPLOAD` window.

Civil 3D may ask you to confirm each file that is outside its trusted locations. To avoid the question, add this folder and `06_Releases` under Options > Files > Trusted Locations.
