{ pkgs, ... }:

let
  mactahoeKvantum = pkgs.callPackage ../../pkgs/mactahoe-kvantum-theme.nix { };
in
{
  qt = {
    enable = true;
    # `gtk` is deprecated in home-manager 26.11; it already resolved to the
    # GTK3 platform theme plugin, so name it explicitly.
    platformTheme.name = "gtk3";
    style.name = "kvantum";
  };

  home.packages = with pkgs; [
    mactahoeKvantum
    libsForQt5.qtstyleplugin-kvantum
    kdePackages.qtstyleplugin-kvantum
  ];
}
