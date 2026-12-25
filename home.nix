{ config, pkgs, lib, ... }:

let 
  dotfiles = "${config.home.homeDirectory}/nixosDotfiles/config";
  create_symlink = path: config.lib.file.mkOutOfStoreSymlink path;
  
  apps = [
    "i3"
    "nvim"
    "ghostty"
    "rofi"
    "polybar"
    "dunst"
  ];
  configs = builtins.listToAttrs (
    map(x: {
      name = x;
      value = x;
    }) apps
  );

in

{

  home.username = "ausr";
  home.homeDirectory = "/home/ausr";
  home.stateVersion = "26.05";

  programs.git = {
    enable = true;
    settings.user = {
      name = "Angel Contreras";
      email = "85417029+Adrendvat@users.noreply.github.com";
    };
  };

  services.poweralertd.enable = true;

  gtk = {
    enable = true;
    iconTheme = {
      name = "Papirus";
      package = pkgs.papirus-icon-theme;
    };
  };

  programs.zsh = {
    enable = true;
    enableCompletion = true;
    autosuggestion.enable = true;
    syntaxHighlighting.enable = true;
    shellAliases = {
      la = "ls -a";
      ll = "ls -l";
      upd = "sudo nixos-rebuild switch --flake ~/nixosDotfiles#nacht";
      lgit = "lazygit";
    };
   initContent  =''
      bindkey "^R" history-incremental-search-backward
    '';
  };

  programs.neovim = {
    enable = true;
    sideloadInitLua = true;
    defaultEditor = true;
    vimAlias = true;
    viAlias = true;
  };

  xdg.configFile = builtins.mapAttrs (name: subpath: {
    source = create_symlink "${dotfiles}/${subpath}";
    recursive = true;
  }) configs;

  # use home.file instead of xdg.configFile for zsh config
}
