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

  nix-homebrew = {
    enable = true;
    inherit user;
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
      "antoniorodr/memo"
      "facebook/fb"
      "openclaw/tap"
      "steipete/tap"
      "yakitrak/yakitrak"
    ];
    brews = [
      "agent-browser"
      "anomalyco/tap/opencode"
      "awscli"
      "cloudflared"
      "cocoapods"
      "espeak-ng"
      "ffmpeg"
      "fish"
      "gemini-cli"
      "gh"
      "herdr"
      "himalaya"
      "libolm"
      "llama.cpp"
      "neovim"
      "node@22"
      "pandoc"
      "rtk"
      "summarize"
      "swift-format"
      "tmux"
      "watchman"
    ];
    casks = [
      "1password-cli"
      "codex"
      "codexbar"
      "ghostty"
      "libreoffice"
      "ngrok"
      "pearcleaner"
      "raycast"
    ];
  };
}
