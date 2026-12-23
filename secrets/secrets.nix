let
  zenbook = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIEGB2G/CHZmS+0pua9buu19aLTcG54LnYi5cJChcvWwf james@zenbook";
  # Fleet
  test = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIESLwy+ZaphKj4iYTdjME/G4f2OgJAwwM3r8mDXDhVeZ user@snowcone";
  rome = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIMAwryK9fnZEb/mMyaajtEsnH+kqQKLIEH+sViK4ERhc colin@rome";
  
in
{
  "test.wgconf.age".publicKeys = [
    zenbook
    test
  ];
  "rome.wgconf.age".publicKeys = [
    zenbook
    rome
  ];
}
