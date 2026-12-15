# sd

The central project contains the `sd-models`, `sd-core`, and `sd-instruments`
Python packages. Build source distributions and wheels for all three from this
directory with:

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