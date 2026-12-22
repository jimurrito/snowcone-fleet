let
  zenbook = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIEGB2G/CHZmS+0pua9buu19aLTcG54LnYi5cJChcvWwf james@zenbook";
  # Fleet
  rome = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAICk70UOsBmj+8aFoz1Y1vhp29vnDsN3m0aWO+KoA7rvT user@snowcone";
in
{
  "rome.wgconf.age".publicKeys = [
    zenbook
    rome
  ];
}
