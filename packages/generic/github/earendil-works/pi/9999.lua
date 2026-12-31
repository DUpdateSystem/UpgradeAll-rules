#!/bin/upa-lua v1
-- Pi (pi-agent): cross-platform coding agent CLI.
-- https://github.com/earendil-works/pi
-- Standalone release assets: pi-linux-{x64,arm64}.tar.gz,
-- pi-darwin-{x64,arm64}.tar.gz, pi-windows-{x64,arm64}.zip.
-- The npm package @earendil-works/pi-coding-agent declares
-- engines.node ">=22.19.0"; Node.js is tracked as a versioned dependency.
local github_releases = require("luaclass.github_releases")

return github_releases.package {
  name = "Pi",
  owner = "earendil-works",
  repo = "pi",
  assets = {
    linux = {
      x86_64 = "^pi-linux-x64.tar[.]gz$",
      aarch64 = "^pi-linux-arm64.tar[.]gz$",
    },
    macos = {
      x86_64 = "^pi-darwin-x64.tar[.]gz$",
      aarch64 = "^pi-darwin-arm64.tar[.]gz$",
    },
    windows = {
      x86_64 = "^pi-windows-x64[.]zip$",
      aarch64 = "^pi-windows-arm64[.]zip$",
    },
  },
  depends = { ">=generic/nodejs-22.19.0" },
}
