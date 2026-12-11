# 发布流程

1. 确认 `main` 上 CI 全绿（fmt / lock / build+clippy+test / smoke）。
2. 更新 `CHANGELOG.md`，提交。
3. 打 tag 并推送：

   ```powershell
   git tag v0.3.0
   git push origin v0.3.0
   ```

4. `release` job 会在 `windows-latest` 上构建并上传：

   ```
   rune-vault-v0.3.0-windows.zip
   ├─ rune-vault.exe
   ├─ assets/
   └─ README.md
   ```

5. 在 Release 页面补充升级说明与已知问题。

## 版本号

语义化版本：`MAJOR.MINOR.PATCH`。0.x 阶段 MINOR 可能包含不兼容的库格式调整，升级前请备份库文件。
