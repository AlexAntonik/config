{ pkgs, host, mkOutOfStoreSymlink, ... }:
{
  environment.systemPackages = with pkgs; [
    opencode # AI coding agent (TUI)

    # MCP servers
    mcp-nixos # NixOS packages & options search
    mcp-k8s-go # Kubernetes cluster management
    gopls # Go language server, `gopls mcp` = MCP mode
    uv # runs the Docker MCP server (uvx mcp-server-docker)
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
      };
    };
  };
}
