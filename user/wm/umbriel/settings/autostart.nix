{ ... }:
{
  programs.umbriel.settings = {
    general.autostart = [
      "fcitx5 -d -r"
      "noctalia"
    ];
  };
}
