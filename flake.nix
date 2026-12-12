{
  description = "tutorial of Godot 4";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = { self, nixpkgs, flake-utils }:
    flake-utils.lib.eachSystem [ "x86_64-linux" ] (system:
      let
        pkgs = nixpkgs.legacyPackages.${system};
        lib = pkgs.lib;

        godot = pkgs.godot_4;
        godotTemplate = godot.export-template;

        # GodotプロジェクトをheadlessでインポートしてLinux向けにエクスポートする
        game = pkgs.stdenv.mkDerivation {
          pname = "survivors-game";
          version = "0.1.0";
          src = lib.fileset.toSource {
            root = ./.;
            fileset = lib.fileset.unions [ ./godot ];
          };
          nativeBuildInputs = [ godot pkgs.makeWrapper ];
          buildPhase = ''
            runHook preBuild
            export HOME=$TMPDIR/home
            # エクスポートテンプレートのパスとして、書き込み可能なパスを指定する
            mkdir -p $TMPDIR/data/godot
            ln -s ${godotTemplate}/share/godot/export_templates $TMPDIR/data/godot/export_templates
            export XDG_DATA_HOME=$TMPDIR/data
            godot --headless --path godot --import 2>&1 | tee import.log
            mkdir -p $TMPDIR/export
            godot --headless --path godot --export-release "Linux" $TMPDIR/export/survivors.x86_64 2>&1 | tee export.log
            if grep -E "SCRIPT ERROR|Parse Error|export for preset .* failed" import.log export.log; then
              echo "Error occured in Godot import/export" >&2
              exit 1
            fi
            runHook postBuild
          '';
          installPhase = ''
            runHook preInstall
            mkdir -p $out/share/survivors $out/bin
            cp -r $TMPDIR/export/. $out/share/survivors/
            makeWrapper $out/share/survivors/survivors.x86_64 $out/bin/survivors
            runHook postInstall
          '';
          dontStrip = true;
          meta.mainProgram = "survivors";
        };
      in {
        packages = {
          inherit game;
          default = game;
        };

        apps.default = {
          type = "app";
          program = lib.getExe game;
        };

        checks = { inherit game; };

        formatter = pkgs.nixfmt;

        devShells.default = pkgs.mkShell {
          packages = [
            godot
            pkgs.just
            pkgs.gdtoolkit_4 # gdformat / gdlint
          ];
          # エディタ用にリンクするエクスポートテンプレートの場所
          GODOT_EXPORT_TEMPLATES =
            "${godotTemplate}/share/godot/export_templates";
          shellHook = ''
            echo "🎮 Godot $(godot --version 2>/dev/null)"
          '';
        };
      });
}
