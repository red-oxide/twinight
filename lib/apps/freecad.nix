# SPDX-FileCopyrightText: 2027 Chris Palmer <chris@red-oxide.org>
# SPDX-License-Identifier: MIT

# FreeCAD (1.1+) preferences, as a parameter tree in freecad-flake's
# userCfg format: groups are attrsets from Root ("BaseApp.Preferences..."),
# and colors are FCUInt, packed RGBA, as { _type = "freecad-uint"; value; }
# (what freecad-flake's lib.uint makes). It sets:
#
# - the built-in FreeCAD Dark or Light theme, by the theme's variant, with
#   the stylesheet's own colors replaced through Themes/UserParameters
# - the 3D view, selection and preselection, the sketcher's geometry and
#   constraint colors, the navigation cube, the Python editor and console,
#   the report view, the tree view, and Draft, Measure, PartDesign,
#   Spreadsheet and TechDraw colors
{ lib, core, ... }:

theme:
let
  c = core.getColors theme;
  inherit (core.getMeta theme) variant;
  dark = variant == "dark";

  uint = value: {
    _type = "freecad-uint";
    inherit value;
  };
  # 0xRRGGBBAA; the editor's colors leave the alpha byte at 0, the way
  # FreeCAD's own themes store them.
  rgba = alpha: name: uint (lib.fromHexString c.${name} * 256 + alpha);
  color = rgba 255;
  editor = rgba 0;
  hex = name: "#${c.${name}}";

  # Lines and points on shapes: dark on a dark theme, the text color on a
  # light one.
  ink = if dark then "base11" else "base05";
in
{
  BaseApp.Preferences = {
    MainWindow = {
      Theme = if dark then "FreeCAD Dark" else "FreeCAD Light";
      StyleSheet = "FreeCAD.qss";
      OverlayActiveStyleSheet = "Freecad Overlay.qss";
      QtStyle = "FreeCAD";
    };

    Themes = {
      ThemeAccentColor1 = color "base0D";
      ThemeAccentColor2 = color "base0E";
      ThemeAccentColor3 = color "base0C";
      # Tokens here take precedence over the theme's own (parameters/*.yaml).
      UserParameters = {
        PrimaryColor = hex "base01";
        TextForegroundColor = hex "base05";
        TextEditFieldBackgroundColor = hex "base00";
        TextUrlColor = hex "base0D";
        MenuBackgroundColor = hex "base10";
        TabbarBackgroundColor = hex "base11";
        InActiveTabBackgroundColor = hex "base10";
        GeneralBorderColor = hex "base02";
        StylesheetIconsColor = if dark then "white" else "black";
        SketcherConflictingConstraintsColor = hex "base08";
        SketcherMalformedConstraintsColor = hex "base08";
        SketcherSolverFailedColor = hex "base12";
        SketcherRedundantConstraintsColor = hex "base09";
        SketcherPartiallyRedundantConstraintsColor = hex "base0D";
        SketcherFullyConstrainedColor = hex "base0B";
        SketcherUnderConstrainedColor = hex "base05";
        SketcherEmptySketchColor = hex "base05";
      };
    };

    View = {
      Simple = true;
      Gradient = false;
      RadialGradient = false;
      UseBackgroundColorMid = false;
      BackgroundColor = color "base00";
      HighlightColor = color "base16";
      SelectionColor = color "base0D";
      AnnotationTextColor = color "base05";
      AxisLetterColor = color "base05";
      BoundingBoxColor = color "base04";
      CbLabelColor = color "base05";
      DefaultShapeColor = color "base04";
      DefaultShapeLineColor = color ink;
      DefaultShapeVertexColor = color ink;
      # Sketcher
      SketchEdgeColor = color "base05";
      SketchVertexColor = color "base05";
      EditedEdgeColor = color "base05";
      EditedVertexColor = color "base08";
      CreateLineColor = color "base05";
      CursorCrosshairColor = color "base05";
      CursorTextColor = color "base04";
      ConstructionColor = color "base0D";
      InternalAlignedGeoColor = color "base0D";
      ExternalColor = color "base0E";
      InvalidSketchColor = color "base09";
      FullyConstrainedColor = color "base0B";
      FullyConstraintElementColor = color "base14";
      FullyConstraintConstructionElementColor = color "base0C";
      FullyConstraintInternalAlignmentColor = color "base0C";
      FullyConstraintConstructionPointColor = color "base15";
      ConstrainedIcoColor = color "base08";
      ConstrainedDimColor = color "base08";
      NonDrivingConstrDimColor = color "base0D";
      ExprBasedConstrDimColor = color "base09";
      DeactivatedConstrDimColor = color "base03";
    };

    NaviCube.Color = color "base04";

    TreeView = {
      TreeActiveColor = color "base0B";
      TreeEditColor = color "base0D";
    };

    OutputWindow = {
      colorText = color "base05";
      colorLogging = color "base0D";
      colorWarning = color "base0A";
      colorError = color "base08";
    };

    Editor = {
      Text = editor "base05";
      Bookmark = editor "base0C";
      Breakpoint = editor "base08";
      Keyword = editor "base0E";
      Comment = editor "base03";
      "Block comment" = editor "base03";
      Number = editor "base09";
      String = editor "base0B";
      Character = editor "base0B";
      "Class name" = editor "base0A";
      "Define name" = editor "base0D";
      Operator = editor "base05";
      "Python output" = editor "base05";
      "Python error" = editor "base08";
      "Current line highlight" = editor "base01";
    };

    Mod = {
      Draft = {
        gridColor = color "base02";
        constructioncolor = color "base0D";
        snapcolor = color "base0A";
      };
      Sketcher.General = {
        GridLineColor = color "base02";
        GridDivLineColor = color "base03";
      };
      Measure.Appearance = {
        DefaultLineColor = color "base0A";
        DefaultTextColor = color "base05";
        DefaultTextBackgroundColor = color "base01";
      };
      PartDesign.DefaultDatumLineColor = color "base09";
      # Spreadsheet keeps colors as text.
      Spreadsheet = {
        TextColor = hex "base05";
        PositiveNumberColor = hex "base05";
        NegativeNumberColor = hex "base08";
        AliasedCellBackgroundColor = hex "base02";
      };
      # The page itself stays white: drawings print.
      TechDraw.Colors = {
        Background = color "base00";
        SelectColor = color "base0D";
        PreSelectColor = color "base16";
      };
    };
  };
}
