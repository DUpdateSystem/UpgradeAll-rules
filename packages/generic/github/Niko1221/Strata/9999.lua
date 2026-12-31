#!/bin/upa-lua v1
-- Strata: cross-platform local LLM inference engine desktop app.
-- https://github.com/Niko1221/Strata
-- Desktop release assets (v0.2.47): Strata-<ver>-linux-x86_64.AppImage,
-- Strata-<ver>-macos-arm64.dmg, Strata-<ver>-windows-x64-setup.exe.
local github_releases = require("luaclass.github_releases")

return github_releases.package {
  name = "Strata",
  owner = "Niko1221",
  repo = "Strata",
  assets = {
    linux = {
      x86_64 = "^Strata-.+-linux-x86_64[.]AppImage$",
    },
    macos = {
      aarch64 = "^Strata-.+-macos-arm64[.]dmg$",
    },
    windows = {
      x86_64 = "^Strata-.+-windows-x64-setup[.]exe$",
    },
  },
}
