{
  inputs,
  pkgs,
  system,
  ...
}:
let
  gitHooks = inputs.self.checks.${system}.git-hooks;

  tex = pkgs.texliveMedium.withPackages (
    ps: with ps; [
      latexmk
      minted
      upquote
      latexindent
      chktex
    ]
  );
in
pkgs.mkShell {
  packages = with pkgs; [
    tex
    texlab
    nixfmt
    deadnix
    statix
  ];

  shellHook = ''
    ${gitHooks.shellHook}
    echo "texlive ready"
  '';

  buildInputs = gitHooks.enabledPackages;
}
