{
  config,
  pkgs,
  lib,
  ...
}:

let
  # Toggle prompt: set programs.starship.enable = false to use p10k + oh-my-zsh
  useOhMyZsh = !(config.programs.starship.enable or false);
in

{
  home.packages = with pkgs; [
    zsh-completions
  ];

  # Binaries installed via `cargo install` (rustup itself comes from nix)
  home.sessionPath = [
    "${config.home.homeDirectory}/.cargo/bin"
    "${config.home.homeDirectory}/.omlx/bin"
  ];

  programs.zsh = {
    enable = true;
    enableCompletion = true;
    autosuggestion = {
      enable = true;
      strategy = [
        "history"
        "completion"
      ];
    };
    syntaxHighlighting = {
      enable = true;
    };
    historySubstringSearch = {
      enable = false;
    };
    history = {
      size = 100000;
      save = 100000;
      share = true;
      ignoreDups = true;
      ignoreAllDups = true;
      ignoreSpace = true;
      expireDuplicatesFirst = true;
    };
    oh-my-zsh = lib.mkIf useOhMyZsh {
      enable = true;
      plugins = [
        "git"
        "sudo"
        "docker"
        "terraform"
        "aws"
        "gcloud"
        "npm"
        "yarn"
        "bun"
        "command-not-found"
        "extract"
      ];
    };
    sessionVariables = {
      # Oh My Zsh path (only needed with oh-my-zsh)
      ZSH = lib.mkIf useOhMyZsh "${pkgs.oh-my-zsh}/share/oh-my-zsh";
      # Rust: rustup from nix (packages/languages/rust.nix), toolchains in ~/.rustup
      # Android SDK
      ANDROID_HOME = "${config.home.homeDirectory}/Library/Android/sdk";
      ANDROID_SDK_ROOT = "${config.home.homeDirectory}/Library/Android/sdk";
      # Editors
      VISUAL = "nvim";
      EDITOR = "nvim";
      # Locale
      LC_ALL = "en_US.UTF-8";
      LANG = "en_US.UTF-8";
      LANGUAGE = "en_US.UTF-8";
    };
    initContent =
      let
        main = ''
            # Raise file descriptor limit (macOS default 256 breaks nix fetchTree/direnv)
          ulimit -n 10240

          # Prevent zsh-autosuggestions + history-substring-search widget recursion
          export FUNCNEST=500

          # fnm owns Node: switch per project on cd (.nvmrc / .node-version)
          eval "$(fnm env --use-on-cd --shell zsh)"
          eval "$(rbenv init - zsh)"

          # pnpm
          export PNPM_HOME="${config.home.homeDirectory}/Library/pnpm"
          export PATH="$PNPM_HOME:$PATH"

          # GPG TTY
          export GPG_TTY=$(tty)

          # Figxit (macOS only)
          ${if pkgs.stdenv.hostPlatform.isDarwin then ''
            export FIGXIT_APP="/Applications/Figxit.app"
            source "$FIGXIT_APP/Contents/Resources/shell/zsh/figxit.zsh"
          '' else ""}

          # Open file(s) in running Neovide instance, or launch a new one
          function v() {
            local socket="/tmp/neovide.pipe"
            if nvr --servername "$socket" --nostart --remote-expr 'v:true' &>/dev/null; then
              # Existing Neovide is running — send files to it
              if [ $# -eq 0 ]; then
                nvr --servername "$socket" --nostart
              else
                nvr --servername "$socket" --nostart "$@"
              fi
            else
              # No running Neovide — clean stale socket and launch new one
              rm -f "$socket"
              neovide --frame ${if pkgs.stdenv.hostPlatform.isDarwin then "buttonless" else "none"} "$@" &
              disown
            fi
          }

          function enativ-watermark () {
            local image_path="''${1:-bfp-propozycja-enativ-lukasz-kurpiewski_org_sekcja_jak_uzyskac_odszkodowanie.jpeg}"
            local watermark_text="''${2:-ENATIV Łukasz Kurpiewski}"
            local text_scale="''${3:-0.01}"
            local color="''${4:-128, 128, 128, 30}"

            watermark-cli "$image_path" "$watermark_text" -t "$text_scale" -c "$color" -q 100
          }
        '';
      in
      main;
    shellAliases = {
      # Navigation
      l = "eza -lA --icons=auto --git";
      ls = "eza --tree --level=2 --long --icons --git";
      lt = "eza --tree --level=2 --long --icons --git";
      lg = "lazygit";
      y = "yazi";
      vi = "nvim";
      vim = "nvim";

      # Dev
      pn = "pnpm";
      yd = "yarn dev --concurrency 20";
      ydt = "yarn dev:turbo --concurrency 20";
      emulator = "emulator -avd Pixel_6_Pro_API_31";
      iosdevices = "xcrun xctrace list devices";

      # Utils
      oc = "opencode";
      pgfix = "rm ~/Library/Application\\ Support/com.tinyapp.DBngin/Engines/postgresql/*/postmaster.pid";
      sozsh = "source ~/.zshrc";
      bu = "brew update && brew upgrade";
      icat = "kitty +kitten icat";
      gpge = "gpg --encrypt --sign --armor -r";
      ghcs = "gh copilot suggest";
      serena = "uvx --from git+https://github.com/oraios/serena serena";
      loaddb = "gupdatedb --localpaths=${config.home.homeDirectory} --prunepaths=/Volumes --output=${config.home.homeDirectory}/locatedb";

      # Exit
      ":q" = "exit";
      ":wq" = "exit";
    };
    plugins =
      # Non-prompt plugins (always loaded)
      [
        {
          name = "you-should-use";
          src = pkgs.zsh-you-should-use;
          file = "share/zsh/plugins/you-should-use/you-should-use.plugin.zsh";
        }
        # Disabled for now: Atuin handles Ctrl+R
        # {
        #   name = "zsh-fzf-history-search";
        #   src = pkgs.zsh-fzf-history-search;
        #   file = "share/zsh-fzf-history-search/zsh-fzf-history-search.plugin.zsh";
        # }
        {
          name = "fzf-tab";
          src = pkgs.zsh-fzf-tab;
          file = "share/fzf-tab/fzf-tab.plugin.zsh";
        }
        {
          name = "kimi-cli";
          src = pkgs.fetchFromGitHub {
            owner = "MoonshotAI";
            repo = "zsh-kimi-cli";
            rev = "50d72a9182f3b8db6667a8c68ee1904482b59020";
            sha256 = "02fsbm410s1zyxsizpi9zx7caj3xfd3p3zh17hy1k4d5300ns4hl";
          };
          file = "kimi-cli.plugin.zsh";
        }
      ]
      # P10k prompt plugins (only when oh-my-zsh is active)
      ++ lib.optionals useOhMyZsh [
        {
          name = "powerlevel10k";
          src = pkgs.zsh-powerlevel10k;
          file = "share/zsh-powerlevel10k/powerlevel10k.zsh-theme";
        }
        {
          name = "powerlevel10k-config";
          src = pkgs.writeTextDir "p10k.zsh" (builtins.readFile ./p10k.zsh);
          file = "p10k.zsh";
        }
      ];
  };
}
