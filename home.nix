{ pkgs, user, ... }:

{
  home.username = user;
  home.homeDirectory = "/Users/${user}";
  home.stateVersion = "24.11";

  # Foundation canary only. Expand after the first switch and rollback are proven.
  home.packages = with pkgs; [
    jq
    mise
  ];

  programs.zsh = {
    enable = true;
    enableCompletion = true;
    initContent = ''
      eval "$(${pkgs.mise}/bin/mise activate zsh)"
    '';
  };
}
