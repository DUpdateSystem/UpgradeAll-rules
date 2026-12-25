# packages/ — UpgradeAll v1 官方 Lua 包仓库

本目录位于 `UpgradeAll-rules` 的 `lua-packages-v1` 分支，是按决策 D3 复用本仓库建立的
UpgradeAll v1 官方 getter Lua 包仓库。`packages/` 本身就是 getter 包仓库的根目录
（例如 `packages/android/github/<owner>/<repo>/<android_package>/`）。

## 旧规则保持不变

- 旧的 `rules/` 目录在本分支上与 `master` 完全一致，未被修改。
- 在 UpgradeAll v1 正式上线之前，**不要**把 `lua-packages-v1` 合并进 `master`。
  上线后再合并，届时旧 `rules/` 的处理另行决定。

## 生成方式

由 UpgradeAll 仓库 `rewrite/flutter-getter-spine` 分支上的
`tools/legacy_rules/convert_legacy_rules.py` 从本分支的 `rules/apps/*.json` 生成：

```sh
python3 tools/legacy_rules/convert_legacy_rules.py <UpgradeAll-rules checkout> packages
```

每个包目录包含 `metadata.jsonc` 和 `9999.lua`。脚本通过 getter 内置的
`luaclass.github_android_apk` / `luaclass.fdroid_android` 获取实时数据，因此
`metadata.jsonc` 为 `9999.lua` 声明了 `allow_free_network`。
`.convert-report.json` 是转换器输出的完整报告（逐条列出已转换与跳过的规则）。

## 转换统计（基于 `master` `004ae42`，共 349 条规则）

已转换 **204** 条：

| 来源 | 数量 |
| --- | --- |
| GitHub（含 GitHub 加速 19 条） | 188 |
| F-Droid | 16 |

跳过 **145** 条：

| 原因 | 数量 | 说明 |
| --- | --- | --- |
| Google Play（暂无 provider） | 79 | alpha 必须包含，待桥接 / provider 支持 |
| 酷安 CoolApk（暂无 provider） | 41 | alpha 必须包含，待桥接 / provider 支持 |
| GitLab（暂无 luaclass provider） | 12 | 待 provider 支持 |
| Magisk 模块（暂无 Magisk 包类型） | 8 | alpha 必须包含，待桥接 / provider 支持 |
| 手机乐园（暂无 provider） | 3 | 已失效的来源 |
| Z直播官网（暂无 provider） | 1 | 已失效的来源 |
| 重复的包 ID | 1 | `SimpleGalleryPro.json` 与 `SimpleGallery.json` 指向同一包，保留后者 |

按决策 D4，alpha 版本必须包含 Google Play、酷安和 Magisk，作为桥接正常工作的证明；
这 128 条规则目前仍是缺口，需要在 alpha 之前补齐对应的桥接 / provider 支持。

`master` 上没有任何 IzzyOnDroid 规则。IzzyOnDroid hub 与
`TwoFactorAuthenticator_Izzy.json` 只存在于 `dev` / `maintenance/izzy-dev-catalog`，
而 `dev` 使用旧版规则格式，当前转换器无法读取。

## 校验状态

`getter --data-dir <dir> repo validate packages`（getter `61f77a2`）目前对全部 204 个包报
`package.lua_runtime`：离线校验不会安装 `getter.provider.github.release_candidates`（188 个）
和 `getter.provider.fdroid.update_candidates`（16 个）。这是 getter 离线校验缺少 stub host 的
已知缺口（M1），不是包本身的错误；没有出现目录结构或 `metadata.jsonc` 解析错误。
getter 的包仓库根目录不要求 `metadata.jsonc`、`metadata/layout.conf` 或 `profiles/`，
因此这里没有添加这类仓库级元数据文件。
