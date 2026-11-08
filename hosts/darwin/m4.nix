{
  config,
  lib,
  pkgs,
  nixpkgs,
  ...
}:
{
  modules = {
    fonts.enable = true;
    hunspell.enable = true;
    nix.enable = true;
    socketVmnet.enable = true;
  };

  documentation.info.enable = false;

  # zsh completions
  environment.pathsToLink = [ "/share/zsh" ];

  networking.hostName = "m4";

  # Enable firewall
  networking.applicationFirewall = {
    enable = true;
    blockAllIncoming = true;
  };

  nix.linux-builder = {
    enable = true;
    ephemeral = true;
    # config = ({ ... }: {
    #   virtualisation.darwin-builder.diskSize = 30 * 1024;
    # });
  };

  # Disable auto-start, use 'sudo launchctl start org.nixos.linux-builder'
  launchd.daemons.linux-builder.serviceConfig = {
    KeepAlive = lib.mkForce false;
    RunAtLoad = lib.mkForce false;
  };

  nix.settings.trusted-users = [
    "root"
    "markus"
  ];

  programs = {
    fish.enable = true;
    zsh.enable = true;
  };

  # Use Touch ID for sudo
  security.pam.services.sudo_local = {
    enable = true;
    touchIdAuth = true;
    reattach = true;
  };

  # Remap Caps Lock to F19 (fake hyper key)
  system.keyboard = {
    enableKeyMapping = true;
    userKeyMapping = [
      {
        HIDKeyboardModifierMappingSrc = 30064771129;
        HIDKeyboardModifierMappingDst = 30064771182;
      }
    ];
  };

  services.skhd = {
    enable = true;
    # package = skhd_zig;
  };

  system.primaryUser = "markus";
  users.users.markus = {
    home = "/Users/markus";
  };

  home-manager.users."markus" = ./. + "/../../users/darwin/markus@m4.nix";

  homebrew = {
    enable = true;
    global = {
      autoUpdate = false;
      brewfile = true;
    };
    onActivation = {
      autoUpdate = true;
      cleanup = "check";
      upgrade = true;
      extraEnv = {
        HOMEBREW_NO_ANALYTICS = "1";
        HOMEBREW_NO_ENV_HINTS = "1";
      };
    };
    greedyCasks = true;
    brews = [
      "mas"
    ];
    casks = [
      "alt-tab"
      "betterdisplay"
      "claude"
      "datagrip"
      "firefox"
      "gimp"
      "intellij-idea-ce"
      "key-codes"
      "rectangle-pro"
      "visual-studio-code"
      "vorta"
      "whatsapp"
      # Work
      "1password"
      "1password-cli"
      "dbeaver-community"
      "google-chrome"
      "microsoft-office"
      "microsoft-teams"
      "telegram-desktop"
    ];
    masApps = {
      # "Keynote" = 361285480;
      # "Numbers" = 361304891;
      # "Pages" = 361309726;
      # "Xcode" = 497799835;
    };
  };
}
