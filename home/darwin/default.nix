{ ... }:

{
  imports = [
    ./raycast.nix
    ./karabiner.nix
    ./sketchybar.nix
    ./omniwm.nix
    ./tuios.nix
  ];

  # Trying OmniWM's own bar instead; flip back to true to restore SketchyBar.
  custom.sketchybar.enable = false;
}
