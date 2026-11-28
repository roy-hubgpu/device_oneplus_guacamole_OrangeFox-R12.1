# OrangeFox Recovery R12 (`fox_12.1`) Device Tree for OnePlus 7 Pro (`guacamole`)

本專案整合了：
- [OrangeFoxRecovery/device_oneplus_guacamole](https://github.com/OrangeFoxRecovery/device_oneplus_guacamole) 的 OrangeFox 專屬設定（A/B 設定、螢幕比例、裝置別名、備份清單等），並升級至 `fox_12.1` (R12) 變數規範
- [TeamWin/android_device_oneplus_guacamole (`android-12.1`)](https://github.com/TeamWin/android_device_oneplus_guacamole/tree/android-12.1) 與 `sm8150-common` / `sm8150` kernel，確保支援 Android 12+ 與 FBE 解密

---

## ☁️ 使用 GitHub Actions 雲端自動編譯（推薦，Windows 也能用）

1. 在 GitHub 建立一個新的 Repository（公開或私人皆可，例如 `device_oneplus_guacamole_fox12.1`）。
2. 將本資料夾內**所有檔案**（包含隱藏資料夾 `.github/workflows/build-orangefox.yml`）上傳到該 Repository。
3. 打開 Repository 的 **Settings → Actions → General → Workflow permissions**，確認勾選 **Read and write permissions**（以便自動建立 Release）。
4. 點選上方分頁 **Actions → Build OrangeFox R12 (OnePlus 7 Pro - guacamole) → Run workflow**。
5. 可自訂 `maintainer`、`fox_version`（預設 `R12.1`）、`build_type`（預設 `Unofficial`），按下 **Run workflow**。
6. 等待約 25–45 分鐘編譯完成後，即可在 **Actions Artifacts** 或 **Releases** 頁面下載 `OrangeFox-*.zip` 與 `OrangeFox-*.img`！

---

## 💻 本機 Linux / WSL2 編譯指令（選用）

若在 Ubuntu 22.04（建議至少 60GB 硬碟空間與 16GB RAM）上編譯：

```bash
# 1. 同步 OrangeFox fox_12.1 原始碼
mkdir -p ~/OrangeFox_sync && cd ~/OrangeFox_sync
git clone https://gitlab.com/OrangeFox/sync.git
cd sync
./orangefox_sync.sh --branch 12.1 --path ~/fox_12.1

# 2. 放入 Device Tree 與相依的 sm8150-common / kernel
cd ~/fox_12.1
# 將本資料夾複製到 device/oneplus/guacamole
git clone --depth=1 -b android-12.1 https://github.com/TeamWin/android_device_oneplus_sm8150-common.git device/oneplus/sm8150-common
git clone --depth=1 -b android-12.1 https://github.com/nebrassy/android_kernel_oneplus_sm8150.git kernel/oneplus/sm8150

# 3. 編譯（OnePlus 7 Pro 為 A/B Recovery-as-Boot，目標為 bootimage）
export ALLOW_MISSING_DEPENDENCIES=true
source build/envsetup.sh
source device/oneplus/guacamole/vendorsetup.sh guacamole
lunch twrp_guacamole-eng
mka -j$(nproc --all) adbd bootimage
```

編譯產物位於 `out/target/product/guacamole/`。

---

## 📱 OnePlus 7 Pro (`guacamole`) 刷入方式

> ⚠️ OnePlus 7 Pro 為 A/B Recovery-as-Boot 裝置，請勿直接 `fastboot flash recovery`。

1. 手機進入 Fastboot 模式（`adb reboot bootloader`）。
2. 先用 `fastboot boot` 暫時開機進入 OrangeFox：
   ```bash
   fastboot boot OrangeFox-*.img
   ```
3. 進入 OrangeFox 後，刷入 `OrangeFox-*.zip` 即可永久安裝至 A/B 雙槽並保留開機核心。
