{
  pkgs,
  lib,
  ...
}:

{
  imports = [
    ./hardware-configuration.nix
  ];

  boot.loader.systemd-boot.enable = lib.mkForce false;
  boot.loader.efi.canTouchEfiVariables = true;
  boot.supportedFilesystems = [ "ntfs" ];
  boot.lanzaboote = {
    enable = true;
    pkiBundle = "/var/lib/sbctl";
  };

  networking.hostName = "nixos";
  networking.networkmanager.enable = true;
  hardware.bluetooth.enable = true;
  # DDC/CI（ddcutil）で外部モニターの明るさを変えるため。i2c-dev を読み込み i2c グループを作る
  hardware.i2c.enable = true;
  services.blueman.enable = true;
  services.tailscale.enable = true;

  time.timeZone = "Asia/Tokyo";

  i18n.defaultLocale = "en_US.UTF-8";
  i18n.extraLocaleSettings = {
    LC_ADDRESS = "en_US.UTF-8";
    LC_IDENTIFICATION = "en_US.UTF-8";
    LC_MEASUREMENT = "en_US.UTF-8";
    LC_MONETARY = "en_US.UTF-8";
    LC_NAME = "en_US.UTF-8";
    LC_NUMERIC = "en_US.UTF-8";
    LC_PAPER = "en_US.UTF-8";
    LC_TELEPHONE = "en_US.UTF-8";
    LC_TIME = "en_US.UTF-8";
  };

  i18n.inputMethod = {
    enable = true;
    type = "fcitx5";
    fcitx5.addons = with pkgs; [
      fcitx5-mozc
      fcitx5-gtk
    ];
  };

  programs.niri = {
    enable = true;
    # niri-flake only supplies the module/settings DSL here; take the
    # compositor from nixpkgs so it comes out of the binary cache instead of
    # being built from source against a pre-removal nixpkgs.
    package = pkgs.niri;
  };

  services.displayManager.sddm = {
    enable = true;
    wayland.enable = true;
    package = pkgs.kdePackages.sddm;
    theme = "sddm-astronaut-theme";
    extraPackages = with pkgs.kdePackages; [
      qtmultimedia
      qtsvg
      qtvirtualkeyboard
    ];
  };

  xdg.portal = {
    enable = true;
    extraPortals = with pkgs; [
      xdg-desktop-portal-gnome
      xdg-desktop-portal-gtk
    ];
    config.niri = {
      default = [
        "gnome"
        "gtk"
      ];
      "org.freedesktop.impl.portal.ScreenCast" = [ "gnome" ];
      "org.freedesktop.impl.portal.Screenshot" = [ "gnome" ];
      "org.freedesktop.impl.portal.FileChooser" = [ "gtk" ];
    };
  };

  security.polkit.enable = true;
  services.gnome.gnome-keyring.enable = true;
  programs.dconf.enable = true;
  services.tuned.enable = true;
  services.upower.enable = true;

  services.gvfs.enable = true;
  services.tumbler.enable = true;

  services.pulseaudio.enable = false;
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
  };

  fonts.packages = with pkgs; [
    noto-fonts
    noto-fonts-cjk-sans
    noto-fonts-cjk-serif
    noto-fonts-color-emoji
    nerd-fonts.jetbrains-mono
    nerd-fonts.symbols-only
  ];

  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];

  users.users.nusk = {
    isNormalUser = true;
    description = "nusk";
    extraGroups = [
      "networkmanager"
      "wheel"
      "video"
      "audio"
      "i2c"
    ];
    shell = pkgs.fish;
  };

  programs.fish.enable = true;
  programs.nix-ld = {
    enable = true;
    libraries = with pkgs; [
      # OpenGL / グラフィック
      libGL
      libglvnd
      mesa
      libdrm
      libgbm

      # X11関連 (XWayland経由でUnityが使う)
      libx11
      libxcomposite
      libxcursor
      libxdamage
      libxext
      libxfixes
      libxi
      libxrandr
      libxrender
      libxscrnsaver
      libxtst
      libxcb
      libxkbfile

      # GTK / GUI
      gtk3
      glib
      pango
      cairo
      gdk-pixbuf
      atk
      at-spi2-atk
      at-spi2-core

      # フォント
      fontconfig
      freetype

      # オーディオ
      alsa-lib
      pulseaudio

      # その他必須系
      libxkbcommon
      nss
      nspr
      cups
      dbus
      expat
      systemd
      zlib
      stdenv.cc.cc.lib
      libuuid
      libsecret
      krb5

      libxml2_13
      icu
      gtk2
      nspr
      giflib
      libjpeg
      libpng
    ];
  };

  # For Games
  hardware.graphics = {
    enable = true;
    enable32Bit = true;
  };

  programs.steam = {
    enable = true;
    extraCompatPackages = with pkgs; [
      proton-ge-bin
    ];
  };

  # WiVRnサーバー
  services.wivrn = {
    enable = true;
    openFirewall = true; # 必要なポートを自動で開ける
    # SteamVR用ゲームをWiVRn(OpenXR)で動かすための互換レイヤ
    monadoEnvironment = {
      XRT_COMPOSITOR_LOG = "debug";
      XRT_PRINT_OPTIONS = "on";
      IPC_EXIT_ON_DISCONNECT = "off";
    };

    # autoStart = true で起動時から動かせるが、手動起動の方が安定
    autoStart = false;
  };

  nixpkgs.config.allowUnfree = true;

  # `programs.nix-ld.libraries` still ships gtk2 for Unity. 26.11 marks gtk2
  # broken (scheduled for removal before 27.05, see nixpkgs#410814), so opt in
  # explicitly rather than letting eval fail. Drop both this handler and the
  # `gtk2` entry above once Unity no longer needs libgtk-x11-2.0.
  nixpkgs.config.problems.handlers."gtk+".broken = "warn";

  environment.systemPackages = with pkgs; [
    vim
    git
    wget
    curl
    sbctl
    lon
    xrizer
    wayvr # VR内オーバーレイ、入れておくと便利
    android-tools # 有線WiVRnやAPKサイドロード用
    (sddm-astronaut.override { embeddedTheme = "pixel_sakura"; })
  ];

  system.stateVersion = "25.11";
}
