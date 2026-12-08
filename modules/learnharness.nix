{ pkgs, ... }:
let
  learnharness = pkgs.appimageTools.wrapType2 {
    pname = "learnharness";
    version = "0.8.0";
    src = pkgs.fetchurl {
      url = "https://github.com/amosblomqvist/learnharness/releases/download/v0.8.0/LearnHarness-0.8.0-x86_64.AppImage";
      hash = "sha256-r3ibkQGXV3fXKaoE120msGuNsU86vNiuoVhVfGFPoLo=";
    };
    extraPkgs = pkgs: with pkgs; [
      gtk3
      nss
      xdg-utils
    ];
  };
in
{
  environment.systemPackages = [
    learnharness

    (pkgs.makeDesktopItem {
      name = "learnharness";
      desktopName = "LearnHarness";
      comment = "Agent harness for learning difficult things";
      exec = "learnharness";
      categories = [ "Education" ];
    })
  ];
}
