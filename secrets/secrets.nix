let
  zenbook = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIEGB2G/CHZmS+0pua9buu19aLTcG54LnYi5cJChcvWwf james@zenbook";
  # Fleet
  rome = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIMAwryK9fnZEb/mMyaajtEsnH+kqQKLIEH+sViK4ERhc colin@rome";
in
{
  "rome.wgconf.age".publicKeys = [
    zenbook
    rome
  ];
}
