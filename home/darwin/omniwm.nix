{ lib, ... }:

{
  # OmniWM's home-manager module was upstreamed from nix-dotfiles into
  # home-manager itself (nix-community/home-manager#... "chore(omniwm): use
  # upstreamed module"), so programs.omniwm is now provided directly by the
  # home-manager input; no extra import needed.

  programs.omniwm = {
    enable = true;

    # Since 0.9 OmniWM reads settings.luau instead of settings.toml. The HM
    # module still only knows the TOML file, so `settings` is left unset and
    # settings.luau is linked directly below (as the 0.9 release notes advise).

    launchd = {
      enable = true;
      keepAlive = true;
    };
  };

  # Home Manager owns this file: changes made in OmniWM's Settings window must
  # be copied back into ./omniwm/settings.luau to survive `darwin-rebuild switch`.
  # `force` re-links it if OmniWM replaced the symlink with a regular file.
  xdg.configFile."omniwm/settings.luau" = {
    source = ./omniwm/settings.luau;
    force = true;
  };

  # Shell/bar overrides on top of OmniWM's built-in default profile.
  xdg.configFile."omniwm/shell/shell.luau" = {
    source = ./omniwm/shell.luau;
    force = true;
  };

  # Custom bar widget: button that opens the menu bar extras (system tray) panel.
  xdg.configFile."omniwm/shell/widgets/tray/init.luau" = {
    source = ./omniwm/widgets/tray/init.luau;
    force = true;
  };

  # Custom bar widget: active window title with a minimum width (bar min length).
  xdg.configFile."omniwm/shell/widgets/title/init.luau" = {
    source = ./omniwm/widgets/title/init.luau;
    force = true;
  };

  # Restart OmniWM whenever a switch changes its config or package, so the new
  # config is always loaded fresh. A restart instead of OmniWM's own live reload
  # also avoids a 0.9 bug: live-reloading bar config can leave macOS menu bar
  # auto-hide switched off at runtime, so windows lose ~30pt at the top.
  # Runs in the background so the switch doesn't wait on OmniWM.
  home.activation.omniwmReload = lib.hm.dag.entryAfter [ "linkGeneration" "setupLaunchAgents" ] ''
    changed=0
    if [ -z "''${oldGenPath:-}" ]; then
      changed=1
    elif ! /usr/bin/diff -rq "$oldGenPath/home-files/.config/omniwm" \
        "$newGenPath/home-files/.config/omniwm" >/dev/null 2>&1; then
      changed=1
    elif [ "$(readlink "$oldGenPath/home-path/Applications/OmniWM.app" 2>/dev/null)" != \
        "$(readlink "$newGenPath/home-path/Applications/OmniWM.app" 2>/dev/null)" ]; then
      changed=1
    fi
    if [ "$changed" = 1 ]; then
      if [ -n "''${DRY_RUN:-}" ]; then
        echo "Would restart OmniWM (config or package changed)"
      else
        echo "OmniWM config or package changed, restarting it"
        /bin/launchctl kickstart -k "gui/$(/usr/bin/id -u)/org.nix-community.home.omniwm" >/dev/null 2>&1 &
      fi
    fi
  '';
}
