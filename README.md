# LaTeX template

Nix flake template for LaTeX documents, built on [purr](https://flakehub.com/f/nixcafe/purr) and [git-hooks.nix](https://flakehub.com/f/cachix/git-hooks.nix). Part of [develop-templates](https://github.com/nixcafe/develop-templates).

## Setup

Initialize in the current directory:

```bash
nix flake init -t "github:nixcafe/develop-templates#latex" --refresh
```

Or register the template flake once under `beans`:

```bash
nix registry add beans "github:nixcafe/develop-templates"
nix flake init -t beans#latex
```

If you use [cattery-modules](https://github.com/nixcafe/cattery-modules), `beans` is already registered.

To create a new GitHub repository directly:

```bash
gh repo create my-latex-project --template nixcafe-develop/latex --clone
```

Enter the shell:

```bash
direnv allow
# or
nix develop
```

No `flake.lock` is shipped. The first Nix command generates one.

## Build

```bash
latexmk -pdf main.tex
```

This writes `main.pdf`. PDF files and intermediate TeX outputs are ignored in `.gitignore`.

## Tools

| Tool | Role |
|------|------|
| `texliveMedium` | TeX Live medium scheme |
| `latexmk` | Build runner |
| `texlab` | LaTeX LSP server |
| `chktex` | LaTeX linter |
| `latexindent` | LaTeX formatter |
| `minted` | Code highlighting via Pygments |
| `nixfmt` | Formats Nix files (`nix fmt`) |
| `deadnix` | Finds unused Nix bindings |
| `statix` | Lints Nix files |

`upquote` is included alongside `minted`, so `minted` works out of the box without adding extra Python packages.

Pre-commit hooks for `nixfmt`, `deadnix`, and `statix` live in `develop/checks/git-hooks/default.nix` and install when you enter the shell.

## Layout

```text
.
├── .envrc
├── .gitignore
├── flake.nix
├── main.tex
├── statix.toml
└── develop/
    ├── checks/
    │   └── git-hooks/
    │       └── default.nix
    └── shells/
        └── default/
            └── default.nix
```

## Customization

### TeX Live packages

Edit `tex` in `develop/shells/default/default.nix`:

```nix
tex = pkgs.texliveMedium.withPackages (
  ps: with ps; [
    latexmk
    minted
    upquote
    latexindent
    chktex
    biblatex
  ]
);
```

Swap `pkgs.texliveMedium` for `pkgs.texliveSmall` (smaller install) or `pkgs.texliveFull` (all packages) as needed.

### Extra packages

Add packages in `develop/shells/default/default.nix`:

```nix
packages = with pkgs; [
  tex
  texlab
  nixfmt
  deadnix
  statix
  inkscape
];
```

## Commands

```bash
nix develop             # open dev shell
latexmk -pdf main.tex   # build main.pdf
latexmk -C              # clean build artifacts
nix fmt                 # format Nix files
nix flake check         # run git-hooks check
```
