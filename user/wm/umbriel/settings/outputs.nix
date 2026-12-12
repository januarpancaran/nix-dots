{ ... }:
{
  programs.umbriel.settings = {
    output."eDP-1" = {
      scale = 1.25;
      workspaces = "dynamic";
      layout.mode = "scrolling";
    };
  };
}
