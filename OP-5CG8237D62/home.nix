{ config, pkgs, ... }:

{
  imports = [
    #./cosmic.nix
    ./evil-helix.nix
    ./gtk.nix
    #./japanese.nix
  ];
  home.username = "otakuproductions";
  home.homeDirectory = "/home/otakuproductions";
  home.stateVersion = "25.11";
  programs.git = {
    enable = true;
    lfs.enable = true;
    settings = {
      user.name = "Otaku Productions";
      user.email = "otakuproductions@gmail.com";
      credential.helper = "!${pkgs.gh}/bin/gh auth git-credential";
    };
  };
}
