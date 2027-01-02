{
  pkgs,
  userSettings,
  ...
}:
{
  programs.git = {
    package = pkgs.git;
    enable = true;

    settings = {
      user = {
        name = userSettings.gitUsername;
        email = userSettings.gitEmail;
      };

      core.editor = "nvim";
      init.defaultBranch = "main";
      pull.rebase = true;
      push.autoSetupRemote = true;
      fetch.prune = true;
      merge.conflictStyle = "zdiff3";
      diff.algorithm = "histogram";
      rerere.enabled = true;

      rebase = {
        autoStash = true;
        autoSquash = true;
        updateRefs = true;
      };
    };
  };
}
