# Rune Vault · desktop

Rune Vault 的 Windows 客户端，基于 [Rune](https://github.com/anomalyco/rune) 构建。

- 独立 workspace，固定 Rune 的 rev（见 `Cargo.toml`）
- 复用 `vendor/passwd-core` 的加密与存储
- `--native-messaging` 提供浏览器扩展的 stdio 通道
- `rust-toolchain.toml` 固定 1.99.1

## 本地运行

```powershell
$env:PASSWD_DATA_DIR = "$env:TEMP\rune-vault-dev"
cargo run --locked
```

## 快照与断言

```powershell
pwsh -File ../../scripts/verify.ps1
```

生成 5 张 PNG 与元素树 JSON，并断言关键控件存在。
