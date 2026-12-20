# sd

## Latest releases

- [sd-models](https://github.com/ventugol-adrien/sd-models/releases/latest)
- [sd-core](https://github.com/ventugol-adrien/sd-core/releases/latest)
- [sd-instruments](https://github.com/ventugol-adrien/sd-instruments/releases/latest)
- [sd-router](https://github.com/ventugol-adrien/sd-router/releases/latest)

## Build

See [sd-router](sd-router/README.md) for the shared CLI and HTTP daemon.

Build source distributions and wheels for all four packages from this directory with:

```sh
bash build-all.sh
```

Artifacts are written to `dist/<package>/`. The build order starts with
`sd-models`, which `sd-core` depends on.

## Releases

Publish [the reusable workflow](.github/workflows/release.yml) on `main` in
`ventugol-adrien/sd` before pushing the child workflows. Each child calls it
on pushes to `main`. Checkout, GitHub permissions, tags, and releases belong
to the calling repository, not `sd`.

Every push builds the child package. When its `project.version` changes from
the pre-push version, the workflow creates `v<version>` at the pushed commit
and uses that commit's message as the GitHub Release notes. A rerun can update
the notes for that same commit but cannot reuse another commit's tag.
Branch creation and unchanged versions skip publishing.

To publish the initial commits once, run this after the shared workflow and
all three callers are on `main` (the default branch in each child):

```sh
for repo in sd-models sd-core sd-instruments; do
    gh workflow run release.yml --repo "ventugol-adrien/$repo" --ref main || break
done
```

Manual runs build the first commit on main's first-parent history and use its
version and message. They skip publishing if any `v` followed by a digit tag
already exists. Normal pushes still require a version change.