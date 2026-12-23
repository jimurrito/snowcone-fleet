# snowcone-fleet

NixOS configurations for the machines in my [snowcone](https://github.com/jimurrito/snowcone) fleet.
Each machine is built with `snowcone.lib.mkSnowcone` from its own settings and hardware files.

## Layout

```
flake.nix                 # one nixosConfiguration per machine
builds/<host>/settings.nix  # hostname, user, storage, enabled apps
builds/<host>/hardware.nix  # hardware config (empty = use snowcone's generic x86_64 module)
secrets/secrets.nix       # agenix recipients for each secret
secrets/*.age             # encrypted secrets (e.g. WireGuard configs)
```

## Usage

Run on the target machine from a checkout of this repo:

```sh
# Rebuild
sudo nixos-rebuild boot --flake .#<host>

# Pull the latest snowcone and rebuild
nix flake update snowcone
sudo nixos-rebuild boot --flake .#<host>
```

## Adding a machine

1. Copy `builds/test/` to `builds/<host>/` and edit `settings.nix`.
2. Add a `<host> = snowcone.lib.mkSnowcone { ... };` entry to `flake.nix`.
3. If the machine needs secrets, add its SSH host key to `secrets/secrets.nix` and create the secret:
   ```sh
   cd secrets && agenix -e <host>.wgconf.age
   ```

## Secrets

Secrets are encrypted with [agenix](https://github.com/ryantm/agenix). After changing recipients in
`secrets/secrets.nix`, re-encrypt with:

```sh
cd secrets && agenix -r
```
