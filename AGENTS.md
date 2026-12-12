# Working on jrm-bundle

Use the existing checkout. Inspect the current branch before choosing examples
or build commands. Start new development branches from `main`.

## Verify LaTeX interfaces

- Check the active engine version and use `kpsewhich` to locate dependencies.
  A TeX Live release number alone does not imply a full installation.
- Verify commands, keys and version requirements against the matching manual
  via `texdoc` or CTAN, then upstream sources and examples. Use TeX Stack
  Exchange for additional context. Cite the relevant section or source for
  non-obvious behavior and flag anything you could not verify.

## Develop packages

- Keep each package independently loadable. Declare direct dependencies and
  document required engines, minimum LaTeX versions and external tools.
- Preserve existing public commands, defaults and key names. Follow the
  package's naming conventions and namespace new internals by module.
- Prefer modern kernel interfaces, using `expl3` and `l3keys` where useful.
  Explain design choices that affect compatibility or add dependencies.
- Update documentation alongside public changes. Include a minimal compilable
  example for each new feature. Follow the TeX Directory Structure (TDS)
  when preparing distribution archives.

## Validate changes

Use TeX Live 2026 with LuaLaTeX as the reference environment. Check pdfLaTeX
and XeLaTeX where supported. From the repository root, run the relevant
commands below when the corresponding examples are present.

```sh
latexmk -lualatex -interaction=nonstopmode -halt-on-error examples/jrm-mintedbox-languages.tex
latexmk -pdf -interaction=nonstopmode -halt-on-error examples/jrm-mintedbox-languages.tex
latexmk -xelatex -interaction=nonstopmode -halt-on-error examples/jrm-mintedbox-languages.tex
latexmk -pdf -interaction=nonstopmode -halt-on-error examples/jrm-xsim-open-themes.tex
latexmk -lualatex -interaction=nonstopmode -halt-on-error examples/jrm-xsim-tcolorbox-templates.tex
```

- Keep default restricted shell escape for `minted` 3. Verify fresh highlighting
  in a clean build directory. If it fails, check the log, the active
  `latexminted` helper and `kpsewhich -var-value=shell_escape_commands`
  before changing the environment. Do not add unrestricted `-shell-escape`.
- For a new package without tests, compile a minimal document using the local
  source. Add regression coverage and run `l3build check` when configured.
- Check logs for new warnings and unresolved references. Inspect the PDF for
  layout changes. Report engines tested, failures and skipped checks.
- Keep generated files and highlighting caches out of commits.
