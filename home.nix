{ pkgs, user, ... }:

{
  home.username = user;
  home.homeDirectory = "/Users/${user}";
  home.stateVersion = "24.11";

  # User-installed launchers such as Hermes live here.
  home.sessionPath = [ "$HOME/.local/bin" ];

  # Portable user and Hermes runtime tools. Mutable Hermes state stays outside Nix.
  home.packages = with pkgs; [
    ffmpeg
    gh
    himalaya
    jq
    mise
  ];

  programs.zsh = {
    enable = true;
    enableCompletion = false;
    initContent = ''
      eval "$(${pkgs.mise}/bin/mise activate zsh)"
    '';
  };
}
