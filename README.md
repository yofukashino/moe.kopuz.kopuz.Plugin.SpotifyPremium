
### Example flatpak plugin manifest for kopuz.

This is example for flatpak manifest using [kopuz-plugin-spotify](https://github.com/FormalSnake/kopuz-plugin-spotify.git)

### Build command

```bash
flatpak-builder --force-clean builddir moe.kopuz.kopuz.Plugin.SpotifyPremium.yml
```

### Adapt to your plugin

- Update `REPO_URL` in `generate-sources.sh` and regen the sources
- Change Filename `moe.kopuz.kopuz.Plugin.*` to reflect the plugin id
- Edit the manifest with same plugin id `moe.kopuz.kopuz.Plugin.*`
- Replace all instances of `SpotifyPremium` with the id suffix you chose in previous step
- Update the following in primary git source: `url`,`tag`,`commit`
- Update the metainfo source and content or remove it if maintained in upstream repo
- Update the build commands to copy correct `wasm`/`toml` `plugin.wasm` and `kopuz-plugin.toml`

