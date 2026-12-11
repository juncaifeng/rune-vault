# 贡献指南

## 环境

- Windows 10/11
- Rust 1.99+（见 `apps/desktop/rust-toolchain.toml`）
- Visual Studio Build Tools（MSVC 链接器）

## 本地开发

```powershell
cd apps/desktop
$env:PASSWD_DATA_DIR = "$env:TEMP\rune-vault-dev"
cargo run --locked
```

## 提交前

CI 会跑这些，本地可以先跑一遍：

```powershell
cargo fmt --all --check
cargo clippy --locked --all-targets
cargo test --locked
pwsh -File ../../scripts/verify.ps1
```

## 约定

- 提交信息用 `type: subject`（feat / fix / docs / chore / refactor）
- 一个 PR 只做一件事，附上动机与验证方式
- 涉及 UI 的改动，附上 `verify.ps1` 生成的截图
- 不引入联网、遥测、自动更新等默认行为

## 分支

- `main` 受保护，CI 全绿才能合并
- 发布用 tag：`v0.3.0` → 自动打包 Release
