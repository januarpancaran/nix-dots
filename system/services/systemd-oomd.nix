{
  systemd.oomd = {
    enable = true;
    enableRootSlice = false;    # this option is pressure-based
    enableSystemSlice = true;
    enableUserSlices = true;
  };

  # swap-based killing on the root slice
  systemd.slices."-".sliceConfig.ManagedOOMSwap = "kill";
}
