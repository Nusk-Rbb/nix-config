{ config, ... }:

{
  # Google Drive mounted at ~/GoogleDrive via a systemd user service.
  # The OAuth token is not in the Nix store: obtain it once with
  # `nix run nixpkgs#rclone -- authorize drive` and save the JSON to the
  # path below (chmod 600). It is injected into rclone.conf at activation.
  programs.rclone = {
    enable = true;
    remotes.gdrive = {
      config = {
        type = "drive";
        scope = "drive";
      };
      secrets.token = "${config.xdg.dataHome}/rclone/gdrive-token.json";
      mounts."" = {
        enable = true;
        mountPoint = "${config.home.homeDirectory}/GoogleDrive";
        options = {
          vfs-cache-mode = "full";
          vfs-cache-max-size = "10G";
        };
      };
    };
  };
}
