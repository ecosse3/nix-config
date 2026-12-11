{
  config,
  inputs,
  lib,
  pkgs,
  username,
  ...
}:

{
  imports = [
    ./ghostty.nix
    ./herdr.nix
    ./lazygit.nix
    ./neovide.nix
    ./neovim.nix
    ./shell/zsh.nix
    ./shell/starship.nix
    ./wezterm.nix
    ./yazi.nix
    # ./zen-browser.nix # FIXME: broken on darwin (structuredAttrs + stdenv-darwin wrapper issue)
  ];

  fonts.fontconfig.enable = pkgs.stdenv.hostPlatform.isLinux;

  home.username = username;
  home.homeDirectory =
    if pkgs.stdenv.hostPlatform.isLinux then "/home/${username}" else "/Users/${username}";

  # ╭──────────────────────────────────────────────────────────╮
  # │ Packages                                                 │
  # ╰──────────────────────────────────────────────────────────╯
  home.packages =
    with pkgs;
    [
      # AI
      ollama
      inputs.codex-nix.packages.${pkgs.system}.default

      # System utils
      age
      awscli2
      cmake
      gnumake
      coreutils
      exiftool # metadata
      ffmpeg # audio/video processing
      ffmpegthumbnailer # video thumbnails (yazi)
      findutils
      glow # markdown viewer
      gnugrep
      gnused
      htop
      imagemagick # image manipulation
      mmv # mass move/rename
      ncdu # disk usage analyzer
      pandoc # document converter
      poppler
      qpdf # PDF manipulation
      slack
      spotify
      unzip
      vim
      wget
      # yt-dlp # video downloader

      # DB tools
      mongosh # MongoDB shell

      # Dev tools
      act # GitHub Actions locally
      ast-grep # code search
      cloc # count lines of code
      cloudflared
      croc # file transfer
      fastfetch
      herdr
      hyperfine # benchmarking
      just # task runner (see Justfile)
      # packer # fails for some reason on the new machine
      ripgrep
      sqlite
      stow
      terraform

      # Dev containers
      devenv # dev shell environments
      devpod

      # Database tools
      tableplus

      # WireGuard tools
      wireguard-tools

      # TUI
      gpg-tui # GPG TUI
      inputs.superfile.packages.${pkgs.stdenv.hostPlatform.system}.default
      jiratui # Jira TUI
      lazydocker
      ngrok
      tuios # terminal-based window manager
      zellij

      # Utilities
      catimg # display images in terminal
      qmk # keyboard firmware
      qrencode # for pass QR codes
      rclone # cloud storage sync
      scrcpy # Android screen mirroring
      sops # secrets ops
      speedtest-cli
      timewarrior # time tracking
    ]
    ++ lib.optionals pkgs.stdenv.hostPlatform.isLinux [
      pinentry-gnome3
      cava
      firefox
      matugen
      karere
      wdisplays
      wl-clipboard
    ]
    ++ lib.optionals pkgs.stdenv.hostPlatform.isDarwin [
      mas # Mac App Store CLI
      skhd # macOS hotkey daemon
      nowplaying-cli # macOS Now Playing info
      switchaudio-osx # macOS audio source switcher
    ];

  # ╭──────────────────────────────────────────────────────────╮
  # │ Programs                                                 │
  # ╰──────────────────────────────────────────────────────────╯
  # Shell history search on Ctrl+R; Up arrow keeps the native zsh history
  programs.atuin = {
    enable = true;
    enableZshIntegration = true;
    flags = [ "--disable-up-arrow" ];
  };

  programs.bat = {
    enable = true;
  };

  programs.delta = {
    enable = true;
    enableGitIntegration = true;
    options = {
      line-numbers = true;
      side-by-side = false;
      navigate = true;
    };
  };

  programs.direnv = {
    enable = true;
    enableZshIntegration = true;
    nix-direnv.enable = true;
  };

  programs.ssh = {
    enable = true;
    enableDefaultConfig = false;
    settings."*" = {
      Compression = "yes";
      ServerAliveInterval = 60;
      ForwardAgent = "no";
    }
    // lib.optionalAttrs pkgs.stdenv.hostPlatform.isDarwin {
      UseKeychain = "yes";
      AddKeysToAgent = "yes";
    };
  };

  programs.discord = {
    enable = true;
  };

  programs.eza = {
    enable = true;
    enableZshIntegration = true; # replaces ls with eza
    icons = "auto";
    git = true;
  };

  programs.fd = {
    enable = true;
  };

  programs.fzf = {
    enable = true;
    enableZshIntegration = true;
    historyWidget.zsh.command = ""; # Ctrl+R belongs to Atuin
  };

  programs.gh = {
    enable = true;
    settings.git_protocol = "ssh";
    settings.aliases.co = "pr checkout";
  };

  programs.gpg.enable = true;

  programs.git = {
    enable = true;
    lfs.enable = true;
    settings = {
      user.name = "ecosse3";
      user.email = "luk.kurpiewski@gmail.com";
      init.defaultBranch = "main";
      push.autoSetupRemote = true;
      pull.rebase = true;
      rebase.autoStash = true;
      merge.conflictStyle = "zdiff3";
      diff.algorithm = "histogram";
      diff.colorMoved = "default";
      commit.verbose = true;
      rerere.enabled = true;
      branch.sort = "-committerdate";
      log.date = "iso";
      alias = {
        graph = "log --decorate --oneline --graph";
        p = "pull --ff-only";
        co = "checkout";
        s = "status --short --branch";
      };
    };
    ignores = [
      ".direnv"
      "result"
      ".DS_Store"
      ".claude"
    ];
  };

  programs.claude-code = {
    enable = true;
    package = pkgs.claude-code;
  };

  programs.jq.enable = true;

  programs.obsidian = {
    enable = true;
  };

  programs.opencode = {
    enable = true;
  };

  programs.password-store = {
    enable = true;
    settings = {
      PASSWORD_STORE_DIR = "${config.home.homeDirectory}/.password-store";
    };
  };

  # Ruby version manager
  programs.rbenv = {
    enable = true;
    enableBashIntegration = true;
    enableZshIntegration = true; # provides rbenv init - zsh plugin is not needed
  };

  # Python project manager (replaces pip/venv/pyenv)
  programs.uv = {
    enable = true;
  };

  programs.zoxide = {
    enable = true;
    enableZshIntegration = true; # provides z command (replaces oh-my-zsh z plugin)
  };

  # ╭──────────────────────────────────────────────────────────╮
  # │ Activation                                                │
  # ╰──────────────────────────────────────────────────────────╯
  # home.activation.skillsUpdate = {
  #   after = [ "writeBoundary" ];
  #   before = [ ];
  #   data = ''
  #     run ${pkgs.bun}/bin/bunx skills update --global
  #   '';
  # };

  # ╭──────────────────────────────────────────────────────────╮
  # │ Session Variables                                         │
  # ╰──────────────────────────────────────────────────────────╯
  # Bun itself comes from nixpkgs (packages/languages/nodejs.nix); this dir
  # only holds `bun add -g` binaries, so keep it last to never shadow Nix.
  home.sessionVariables = {
    PATH = "$PATH:$HOME/.bun/bin";
  };

  # ╭──────────────────────────────────────────────────────────╮
  # │ Services                                                 │
  # ╰──────────────────────────────────────────────────────────╯
  services.gpg-agent = {
    enable = true;

    defaultCacheTtl = 86400;
    maxCacheTtl = 86400;
    enableZshIntegration = true;

    pinentry.package = if pkgs.stdenv.hostPlatform.isDarwin then null else pkgs.pinentry-gnome3;
    extraConfig = lib.optionalString pkgs.stdenv.hostPlatform.isDarwin ''
      pinentry-program /opt/homebrew/bin/pinentry-mac
    '';
  };

  home.stateVersion = "25.11";
}
