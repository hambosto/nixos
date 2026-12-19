{ pkgs, ... }:
{
  fonts.enableDefaultPackages = false;
  fonts.packages = with pkgs; [ ];

  stylix = {
    enable = true;
    base16Scheme = {
      base00 = "#081421";
      base01 = "#0F2233";
      base02 = "#1B3045";
      base03 = "#35495D";
      base04 = "#8197A8";
      base05 = "#C7D5DF";
      base06 = "#DCE7EF";
      base07 = "#F4F8FB";
      base08 = "#D47770";
      base09 = "#D88C5C";
      base0A = "#F0B65F";
      base0B = "#A0B58C";
      base0C = "#77B8C9";
      base0D = "#65A9D2";
      base0E = "#B39AB3";
      base0F = "#A56F56";
    };
    cursor = {
      name = "Bibata-Modern-Ice";
      package = pkgs.bibata-cursors;
      size = 24;
    };
    enableReleaseChecks = false;
    fonts = {
      emoji = {
        name = "Noto Color Emoji";
        package = pkgs.noto-fonts-color-emoji;
      };
      monospace = {
        name = "Maple Mono NF";
        package = pkgs.maple-mono.NF-unhinted;
      };
      sansSerif = {
        name = "HarmonyOS Sans";
        package = pkgs.harmonyos-sans;
      };
      serif = {
        name = "HarmonyOS Sans";
        package = pkgs.harmonyos-sans;
      };
      sizes = {
        applications = 14;
        desktop = 14;
        popups = 14;
        terminal = 11;
      };
    };
    icons = {
      enable = true;
      dark = "Colloid-Dark";
      light = "Colloid-Light";
      package = pkgs.colloid-icon-theme;
    };
    image = ../../assets/japan.png;
    opacity = {
      applications = 0.7;
      desktop = 0.7;
      popups = 0.7;
      terminal = 0.7;
    };
    polarity = "dark";
    targets = {
      chromium.enable = false;
      gtksourceview.enable = false;
      kmscon.enable = false;
      nixos-icons.enable = false;
      plymouth.enable = false;
      regreet.enable = false;
    };
  };
}
