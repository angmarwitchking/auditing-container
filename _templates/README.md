# _templates

## One-time setup (on the Kali VM)
    cd ~/Documents/Web3-Bounties/_templates
    cp /path/to/old/audit-workbench/bin/audit-setup.sh image/bin/   # optional
    bin/build-images                     # solidity, rust, cairo, move
    mkdir -p ~/.local/bin && ln -s "$PWD/bin/new-target" ~/.local/bin/new-target

## Move the old targets out of the audit-targets volume (one time)
    bin/migrate-targets scan     # copies the volume to ../_migrate, writes _migrate/plan.tsv
    # edit plan.tsv: fix platform/protocol/langs, delete rows you don't want
    bin/migrate-targets apply    # builds each target with new-target --from=...
    # check everything opens, then:
    rm -rf ../_migrate && docker volume rm audit-targets

## New target
    new-target ImmuneFi base solidity https://github.com/<org>/<repo> [tag|commit]
    code ~/Documents/Web3-Bounties/ImmuneFi/base   ->  Reopen in Container

Programs with several repos (e.g. Circle): use program/repo as the protocol —
    new-target HackerOne circle/aptos-cctp move <url>
Each repo gets its own devcontainer; HackerOne/circle/NOTES.md holds program-wide notes.

Mixed-language targets: `solidity+cairo`, `rust+solidity`, ... (image is built on first use).
Changed something in image/bin? Re-run bin/build-images.
Open ONE protocol folder per VS Code window — never Web3-Bounties/ or a platform folder.

## Wake crash on first open
fix-wake.sh runs on container start, but on a brand-new container the Wake extension
installs after that. If the Wake LSP crashes the first time: run `fix-wake.sh` in the
container terminal, then Developer: Reload Window. Later starts patch automatically.
