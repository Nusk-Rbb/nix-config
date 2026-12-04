{ config, ... }:

let
  # Symlink straight to the checkout (not the Nix store) so Claude Code and
  # manual edits can write to it and changes show up in git without a rebuild.
  repo = "${config.home.homeDirectory}/Develop/dotfile/nix-config";
in
{
  home.file.".claude/CLAUDE.md".source =
    config.lib.file.mkOutOfStoreSymlink "${repo}/home/shared/claude/CLAUDE.md";
}
