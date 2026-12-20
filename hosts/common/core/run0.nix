{ lib, config, ... }:
{
  security = {
    run0 = {
      # Require authentication from users of the group wheel
      wheelNeedsPassword = true;

      # Make sudo an alias only if Sudo (and its Rust variant) is not enabled
      enableSudoAlias = lib.mkDefault (!config.security.sudo.enable && !config.security.sudo-rs.enable);

      # Enable run0
      enable = lib.mkDefault true;
    };

    # Disable Sudo by default
    sudo.enable = lib.mkDefault false;
    sudo-rs.enable = lib.mkDefault false;
  };
}
