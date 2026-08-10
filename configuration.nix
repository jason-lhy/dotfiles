{ user, host, ... }:

{
  # Determinate manages the Nix daemon.
  nix.enable = false;
  nixpkgs.config.allowUnfree = true;
  nixpkgs.hostPlatform = "aarch64-darwin";

  networking.hostName = host;
  system.primaryUser = user;
  users.users.${user}.home = "/Users/${user}";
  system.stateVersion = 6;

  # Keep the global shell minimal; Home Manager only activates mise.
  programs.zsh.enableCompletion = false;

  nix-homebrew = {
    enable = true;
    inherit user;
    # One-time adoption of the existing /opt/homebrew repository. Installed
    # packages and taps are preserved; cleanup remains disabled below.
    autoMigrate = true;
  };

  # Transitional inventory: declare what is already installed, but never remove
  # undeclared packages during adoption. Portable CLIs move to Nix incrementally.
  homebrew = {
    enable = true;
    onActivation = {
      cleanup = "none";
      autoUpdate = false;
      upgrade = false;
    };
    taps = [
      "anomalyco/tap"
      "facebook/fb"
      "openclaw/tap"
      "steipete/tap"
    ];
    brews = [
      "agent-browser"
      "anomalyco/tap/opencode"
      "awscli"
      "cloudflared"
      "cocoapods"
      "espeak-ng"
      "gemini-cli"
      "herdr"
      "libolm"
      "node@22"
      "rtk"
      "summarize"
      "swift-format"
      "watchman"
    ];
    casks = [
      "1password-cli"
      "codex"
      "ghostty"
      "ngrok"
      "zed"
    ];
  };
}
