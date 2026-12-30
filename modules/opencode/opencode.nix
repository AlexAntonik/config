{
  pkgs,
  host,
  mkOutOfStoreSymlink,
  ...
}:
{
  environment.systemPackages = with pkgs; [
    opencode # AI coding agent (TUI)

    # MCP servers
    mcp-nixos # NixOS packages & options search
  ];
  nixpkgs.overlays = [
    (final: prev: {
      python3Packages = prev.python3Packages.overrideScope (
        self: super: {
          fastmcp = super.fastmcp.overridePythonAttrs (old: {
            disabledTests = (old.disabledTests or [ ]) ++ [
              "test_storage_data_structure"
            ];
          });
        }
      );
    })
  ];
  hm.${host.username} = {
    home.file = {
      ".config/opencode/opencode.jsonc" = {
        source = mkOutOfStoreSymlink ./opencode.jsonc;
        force = true;
      };
      ".config/opencode/AGENTS.md" = {
        source = mkOutOfStoreSymlink ./AGENTS.md;
        force = true;
      };
      ".config/opencode/skills" = {
        source = mkOutOfStoreSymlink ./skills;
        force = true;
      };
    };
  };
}
