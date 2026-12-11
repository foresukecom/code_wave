{
  description = "Code Wave（デジタルレイン）の開発環境";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";

  outputs = { nixpkgs, ... }:
    let
      systems = [ "aarch64-darwin" "x86_64-darwin" "aarch64-linux" "x86_64-linux" ];
      forAllSystems = f: nixpkgs.lib.genAttrs systems (system: f nixpkgs.legacyPackages.${system});
    in
    {
      devShells = forAllSystems (pkgs: {
        default = pkgs.mkShell {
          packages = with pkgs; [
            # ローカルで配信して確認する（README の python -m http.server、または http-server）
            python3
            http-server
            # フォーマット・lint（DevContainer で入れていたもの）
            biome
            git
          ];
        };
      });
    };
}
