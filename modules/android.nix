{ pkgs, ... }:

let
  # The parts of the Android SDK that Prema's app needs. Nix downloads and pins them.
  android = pkgs.androidenv.composeAndroidPackages {
    platformVersions = [ "37.0" ];
    buildToolsVersions = [ "36.0.0" "37.0.0" ];
    includeCmake = false;
  };
  sdk = "${android.androidsdk}/libexec/android-sdk";
in
{
  # Google's SDK licence. The build refuses to start without this line.
  nixpkgs.config.android_sdk.accept_license = true;

  # Java 21 is what Capacitor 9 builds with. This also sets JAVA_HOME.
  programs.java = {
    enable = true;
    package = pkgs.jdk21;
  };

  # adb, which talks to your phone over USB.
  environment.systemPackages = [ android.androidsdk ];

  environment.variables = {
    ANDROID_HOME = sdk;
    # Gradle downloads its own copy of a tool called aapt2, and that copy can't
    # run on NixOS. This points it at the one from Nix instead.
    GRADLE_OPTS = "-Dorg.gradle.project.android.aapt2FromMavenOverride=${sdk}/build-tools/37.0.0/aapt2";
  };
}
