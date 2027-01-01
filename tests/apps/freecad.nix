# SPDX-FileCopyrightText: 2027 Chris Palmer <chris@red-oxide.org>
# SPDX-License-Identifier: MIT

{
  lib,
  base24,
  theme,
  hex,
  ...
}:

let
  prefs = (base24.apps.freecad theme).BaseApp.Preferences;
  light = (base24.apps.freecad (theme // { variant = "light"; })).BaseApp.Preferences;
  packed = name: lib.fromHexString (base24.getColor theme name) * 256;
in
{
  # FCUInt colors, packed RGBA: opaque in the 3D view, alpha 0 in the editor.
  packed =
    prefs.View.BackgroundColor == {
      _type = "freecad-uint";
      value = packed "base00" + 255;
    }
    && prefs.Editor.Text.value == packed "base05";
  variant = prefs.MainWindow.Theme == "FreeCAD Dark" && light.MainWindow.Theme == "FreeCAD Light";
  stylesheet =
    prefs.Themes.UserParameters.PrimaryColor == hex "base01"
    && prefs.Themes.UserParameters.TextForegroundColor == hex "base05";
  sketcher = prefs.View.FullyConstrainedColor.value == packed "base0B" + 255;
}
