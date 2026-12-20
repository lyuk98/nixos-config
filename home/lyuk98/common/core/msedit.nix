{ pkgs, ... }:
{
  home = {
    # Add Microsoft Edit
    packages = [ pkgs.msedit ];

    # Set Edit as default editor
    sessionVariables = {
      EDITOR = "edit";
    };
  };
}
