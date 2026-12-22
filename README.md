### Hosts
<!-- HOSTS_START -->
![asus](https://badgen.net/badge/asus/passing/green) ![base-template](https://badgen.net/badge/base-template/passing/green) ![dell](https://badgen.net/badge/dell/passing/green) ![swprod](https://badgen.net/badge/swprod/passing/green) 
<!-- HOSTS_END -->

### Requirements

- NixOS
- EFI partition of at least 512 MB

### Installation

Replace `<hostname>` with the new machine's hostname.

```bash
nix-shell -p git
git clone https://github.com/AlexAntonik/config.git ~/config
cp -r ~/config/hosts/base-template ~/config/hosts/<hostname>
mv ~/config/hosts/<hostname>/base-template.nix ~/config/hosts/<hostname>/<hostname>.nix
```

Edit `~/config/hosts/<hostname>/<hostname>.nix` and `~/config/hosts/<hostname>/hardware.nix`.

Generate the hardware configuration:

```bash
sudo nixos-generate-config --show-hardware-config | sudo tee ~/config/hosts/<hostname>/hardware-gen.nix
```

### Bootstrap host key and secrets

```bash
sudo ssh-keygen -A
sudo cat /etc/ssh/ssh_host_ed25519_key.pub
```

Add the public key to `modules/secrets/agenix-rules.nix`, add the user's SSH public key to the host configuration, then re-encrypt the secrets:

```bash
anix -r
```

### Apply the configuration

```bash
git add -N ~/config/hosts/<hostname>
sudo nixos-rebuild switch --flake ~/config/#<hostname>
```
