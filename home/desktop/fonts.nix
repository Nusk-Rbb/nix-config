{ ... }:

{
  # フォント本体は system/desktop/configuration.nix の fonts.packages で入れる。
  # 既定のままだと sans-serif が DejaVu、日本語のフォールバックが Noto Sans CJK KR
  # （韓国語字形）になるので、日本語を優先して明示する。
  # ~/.config/fontconfig/conf.d/52-hm-default-fonts.conf に出力され、
  # システム側の 52-nixos-default-fonts.conf より先に読まれる。
  fonts.fontconfig = {
    enable = true;
    defaultFonts = {
      sansSerif = [
        "Noto Sans CJK JP"
        "Noto Sans"
      ];
      serif = [
        "Noto Serif CJK JP"
        "Noto Serif"
      ];
      monospace = [
        "JetBrainsMono Nerd Font"
        "Noto Sans Mono CJK JP"
      ];
      emoji = [ "Noto Color Emoji" ];
    };
  };
}
