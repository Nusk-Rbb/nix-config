{ pkgs, ... }:

let
  mactahoeKvantum = pkgs.callPackage ../../pkgs/mactahoe-kvantum-theme.nix { };
in
{
  qt = {
    enable = true;
    # 26.11 removed `qt6Packages.qt6gtk2`, so the `gtk2` platform theme no
    # longer evaluates. `gtk3` uses qtbase's built-in GTK3 platform theme
    # plugin (file dialogs / fonts); Kvantum still drives the widget style.
    platformTheme.name = "gtk3";
    style.name = "kvantum";
  };

  home.packages = with pkgs; [
    mactahoeKvantum
    libsForQt5.qtstyleplugin-kvantum
    kdePackages.qtstyleplugin-kvantum
  ];
}
