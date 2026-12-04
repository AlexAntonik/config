{ pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    # Kubernetes
    kubectl # Cluster CLI
    kubernetes-helm # Package manager for k8s
    k9s # Terminal UI for k8s
    kubectx # kubectx + kubens - switch context/namespace
    kubelogin # kubectl OIDC auth plugin
    stern # Tail logs across pods
    kompose # docker-compose -> k8s manifests

    # GitOps
    fluxcd # Flux CD CLI
    argocd # Argo CD CLI

    # IaC
    terraform # Provisioning
    terragrunt # Terraform wrapper for stacked configs
    ansible # Config management

    # Utils
    dive # Inspect image layers
  ];
}
