{
  inputs = {
    # Nixpkgs
    nixpkgs.url = "https://channels.nixos.org/nixos-unstable/nixexprs.tar.zst";
    nixpkgs-stable.url = "https://channels.nixos.org/nixos-26.11/nixexprs.tar.zst";

    # NixOS-WSL
    nixos-wsl = {
      url = "github:nix-community/NixOS-WSL/main";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # Home Manager
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # Helium Browser
    helium = {
      url = "github:januarpancaran/helium-browser-flake";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # Falcond
    falcond = {
      url = "github:januarpancaran/falcond-flake";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # Umbriel
    umbriel.url = "github:noctalia-dev/umbriel/cachix";

    # Luciole
    luciole.url = "github:noctalia-dev/luciole/cachix";

    # Noctalia
    noctalia.url = "github:noctalia-dev/noctalia/cachix";

    # Noctalia Community Plugins
    noctalia-community-plugins = {
      url = "github:noctalia-dev/community-plugins/main";
      flake = false;
    };

    # Qt6ct-kde
    qt6ct-kde-patch = {
      url = "file+https://aur.archlinux.org/cgit/aur.git/plain/qt6ct-shenanigans.patch?h=qt6ct-kde";
      flake = false;
    };
  };

  outputs =
    inputs:
    let
      # Shared user settings
      userSettings = rec {
        username = "dzian";
        fullName = "Januar Pancaran";
        defaultShell = "zsh"; # or "bash"
        gitUsername = fullName;
        gitEmail = "januar352@gmail.com";

        /*
          Optional Features:
          - enableBrowsers: "helium", "firefox", "brave-origin", "google-chrome", "librewolf", "vivaldi"
          - defaultBrowser: default browser from enableBrowsers
          - enableProgrammingPkgs: install packages from user/packages/programming.nix
        */
        enableBrowsers = [ "helium" ];
        defaultBrowser = "helium";
        enableProgrammingPkgs = true;
      };

      flakeDir = "/home/${userSettings.username}/.dotfiles";

      # Laptop settings
      laptopSettings = {
        system = "x86_64-linux";
        hostname = "homelaptop";
        profile = "laptop";
        bootloader = "limine";
        bootloaderDevice = [ "nodev" ];
        bootloaderEfiMountPoint = "/boot";
        timeZone = "Asia/Jakarta";
        inherit flakeDir;

        /*
          Optional Features:
          - enableGaming: gaming packages setup
          - enableContainers: install containers using podman
          - enableFlatpak: install and setup flatpak
          - enableMySQL: install MySQL service
          - enablePostgreSQL: install PostgreSQL service
          - enableSystemdResolved: set DNS with systemd-resolved
          - enableVM: install virtual machine via qemu and virt-manager
          - enableAndroidDev: install Android Studio + emulator runtime support
        */
        enableGaming = true;
        enableContainers = true;
        enableFlatpak = true;
        enableMySQL = true;
        enablePostgreSQL = true;
        enableSystemdResolved = true;
        enableVM = false;
        enableAndroidDev = false;
      };

      # WSL settings
      wslSettings = {
        system = "x86_64-linux";
        hostname = "hayudaang";
        profile = "wsl";
        timeZone = "Asia/Jakarta";
        inherit flakeDir;

        /*
          Optional Features:
          - enableContainers: install containers using podman
          - enableMySQL: install MySQL service
          - enablePostgreSQL: install PostgreSQL service
        */
        enableContainers = true;
        enableMySQL = true;
        enablePostgreSQL = true;
      };

      mkPkgs =
        system:
        import inputs.nixpkgs {
          inherit system;
          overlays = [
            inputs.helium.overlays.default
            (final: prev: {
              zotero = inputs.nixpkgs-stable.legacyPackages.${prev.stdenv.hostPlatform.system}.zotero;
            })
          ];
          config = {
            allowUnfree = true;
            allowBroken = false;
          };
        };

      mkNixosConfig =
        systemSettings: extraModules:
        inputs.nixpkgs.lib.nixosSystem {
          inherit (systemSettings) system;
          specialArgs = {
            inherit inputs systemSettings userSettings;
          };
          modules = extraModules ++ [
            ./profiles/${systemSettings.profile}/configuration.nix
          ];
        };

      mkHomeConfig =
        systemSettings: extraModules:
        inputs.home-manager.lib.homeManagerConfiguration {
          pkgs = mkPkgs systemSettings.system;
          extraSpecialArgs = {
            inherit inputs systemSettings userSettings;
          };
          modules = extraModules ++ [
            ./profiles/${systemSettings.profile}/home.nix
          ];
        };
    in
    {
      nixosConfigurations = {
        laptop = mkNixosConfig laptopSettings [
          inputs.falcond.nixosModules.default
        ];
        wsl = mkNixosConfig wslSettings [
          inputs.nixos-wsl.nixosModules.default
        ];
      };

      homeConfigurations = {
        laptop = mkHomeConfig laptopSettings [
          inputs.umbriel.homeModules.default
          inputs.luciole.homeModules.default
          inputs.noctalia.homeModules.default
        ];
        wsl = mkHomeConfig wslSettings [ ];
      };
    };
}
