# BentoPDF - Swiftwing fork

This repo [swiftwing-io/bentopdf](https://github.com/swiftwing-io/bentopdf) contains the source code for Swiftwing's hosted version of BentoPDF at https://swiftwing.io/tools/bentopdf.

# Licensing

Swiftwing's use of BentoPDF on https://swiftwing.io is covered by the [BentoPDF Commercial License](https://github.com/alam00000/bentopdf/blob/f1d685bcf607c904f0c6fb385e8048974a2bc8b0/COMMERCIAL-LICENSE.md) purchased by Swiftwing Technology Ltd.

Swiftwing's fork is released here under AGPL-3.0 license to comply with the AGPL-3.0 licenses for the `PyMuPDF`, `Ghostscript` and `CoherentPDF` packages, which are made available as part of the BentoPDF deployment on https://swiftwing.io/tools/bentopdf.

# Repo structure

The original branch is preserved in the `main` branch; Swiftwing's changes are tracked in the `swiftwing-fork` branch.

The `swiftwing-fork` branch contains the following changes:

- Original `README.md` moved to [Bento_README.md](./Bento_README.md)
- Fork-specific README created at [Swiftwing_README.md](./Swiftwing_README.md)
- Symlink created from `README.md` to `Swiftwing_README.md` so it shows by default in Github's web UI
- Create dev environment files (`flake.nix`, `flake.lock`, `pnpm-lock.yaml`)
- Remove non-`en` and -`es` languages
- Update styling to match the rest of https://swiftwing.io
- Don't generate blog posts (remove calls to `generate_blog.mjs` from `package.json`)
- Allow unescaped HTML in footer contents
- Remove BentoPDF logo from `public/` folder to avoid confusion
- Remove unlinked marketing pages in 'simple' mode

# Build and deploy

```bash
# Requires pnpm >= v12.16.0
pnpm --env-file .env.swiftwing run build
rclone -v --no-update-modtime sync ./dist/ <rclone-reference>:<bucket-name>/<folder-path>
```

# Trademarks

All third party product names and trademarks are the property of their respective owners. Their use does not imply affiliation with or endorsement by those owners.

"BentoPDF" is the name of the upstream project and is used here only to credit it.
