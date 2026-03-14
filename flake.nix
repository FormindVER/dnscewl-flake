{
  description = "DNSCewl - DNS Bruteforcing Wordlist Generator";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-25.11";

  outputs =
    { self, nixpkgs }:
    let
      system = "x86_64-linux";
      pkgs = import nixpkgs { inherit system; };
    in
    {
      packages.${system}.default = pkgs.stdenv.mkDerivation rec {
        pname = "dnscewl";
        version = "unstable-2026-03-14";

        src = pkgs.fetchFromGitHub {
          owner = "codingo";
          repo = "DNSCewl";
          rev = "master";
          hash = "sha256-gndYylJ7GDOhoZFzxipeqzhE26PfV6+JzL6rBgqQlAU=";
        };

        nativeBuildInputs = [
          pkgs.gcc
          pkgs.gnumake
        ];

        buildPhase = ''
          make
        '';

        installPhase = ''
          runHook preInstall
          mkdir -p $out/bin
          cp DNScewl $out/bin/DNScewl
          runHook postInstall
        '';

        meta = with pkgs.lib; {
          description = "DNS bruteforcing wordlist generator";
          homepage = "https://github.com/codingo/DNSCewl";
          license = licenses.gpl3Only;
          mainProgram = "DNScewl";
          platforms = platforms.linux;
        };
      };

      apps.${system}.default = {
        type = "app";
        program = "${self.packages.${system}.default}/bin/DNScewl";
      };
    };
}
