{ config, pkgs, ... }:

{
  homebrew = {
    enable = true;
    onActivation.upgrade = true;
    brews = [
      "smithy-cli" # CLI for smithy language
      "tfenv" # Terraform Version Manager
      "tgenv" # A tool to manage multiples Terragrunt versions
      "nicotine-plus" # Music P2P
    ];
    casks = [
      "anki" # Space Repetition System App
      "caffeine" # Keep mac awake
      "calibre" # Book management
      "cleanclip" # Clipboard management
      "dropbox" # Dropbox
      "jdk-mission-control" # JDK Mission Control
      "kindle-comic-converter" # Manga Converter for Kindle
      "kdenlive" # Video Editor
      "macfuse" # NTFS Support
      "obs" # Video/screen recorder
      "protonvpn" # Free VPN client
      "vlc" # Video Player
    ];
  };
}
