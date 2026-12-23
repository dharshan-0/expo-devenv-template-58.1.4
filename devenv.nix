{
  pkgs,
  lib,
  config,
  inputs,
  ...
}: let
  gradleNixPkgs = import inputs.nixpkgs-gradle-9-4-1 {
    system = pkgs.stdenv.system;
  };

  shExe = lib.getExe pkgs.dash;
in {
  android = {
    enable = true;
    reactNative.enable = true;
    emulator.enable = false;
    ndk.enable = true;
    ndk.version = ["27.1.12297006"];
    platforms.version = ["36" "37-0"];
    buildTools.version = ["36.0.0" "37.0.0"];
    abis = ["arm64-v8a"];
  };

  packages = [
    gradleNixPkgs.gradle_9
    inputs.android-nixpkgs.packages.${pkgs.system}.cmake-3-22-1
  ];

  languages.javascript.npm.enable = lib.mkForce false;
  languages.javascript.pnpm.enable = true;

  enterShell =
    /*
    bash
    */
    ''
      printf '#!${shExe}\nexec gradle "$@"\n' > android/gradlew
      chmod +x android/gradlew
    '';
}
