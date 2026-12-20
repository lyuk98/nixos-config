{ pkgs, ... }:
{
  environment = {
    # Add Microsoft Edit
    systemPackages = [ pkgs.msedit ];

    # Set Edit as default editor
    variables = {
      EDITOR = "edit";
    };
  };
}
