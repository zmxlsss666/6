# SM-G9198 (philippe) TWRP 3.0.x — Android 6.0 (twrp-6.0) device tree

为什么不用 OrangeFox fox_10.0（Android 10）：
Android 10 的 init 第一阶段会做一串 `CHECKCALL`（mount/chmod 等），
在 3.10 内核上有失败项，init 直接 `LOG(FATAL)` → 内核 panic → 黑屏 → Download。
换成与内核同代的 Android 6.0 TWRP 3.0.x，init 与 3.10 完全兼容。

## 构建参数（Lazy_Action-Recoverys-Builder → TeamWin [TWRP] Builder）

| 输入 | 值 |
|---|---|
| MANIFEST_URL | https://github.com/minimal-manifest-twrp/platform_manifest_twrp_omni |
| MANIFEST_BRANCH | twrp-6.0 |
| DEVICE_TREE_URL | 你的设备树仓库（本目录内容 push 上去） |
| DEVICE_TREE_BRANCH | main（或你用的分支） |
| DEVICE_PATH | device/samsung/philippe |
| DEVICE_NAME | philippe |
| MAKEFILE_NAME | omni_philippe |
| BUILD_TARGET | recovery |

本地的 OrangeFox workflow 也可改用：把 sync 换成上面这个 manifest 与分支，
`lunch omni_philippe-eng && mka recoveryimage`。

## 文件

- `BoardConfig.mk` — 原厂 boot 头参数（base/offset/dt/cmdline/board SYSMAGIC000）
- `prebuilt/Image` — 原厂 3.10.49 recovery 内核（24,136,832 B）
- `prebuilt/dt.img` — 原厂 QCDT（802,816 B）
- `twrp.fstab` — 分区表（/dev/block/bootdevice/by-name/*）
- `recovery/root/init.recovery.qcom.rc` — 3.10 的 sdhci 路径、android_usb、adb 等
- `omni_philippe.mk` / `device.mk` / `AndroidProducts.mk`

## 注意

- recovery 分区 32MiB，但 aboot 只能加载 ≤ 30MiB（0x1E00000）的镜像；
  原厂内核占 ~24.1MiB + dt 0.8MiB，ramdisk 需 ≤ ~6.5MiB（gzip 后）。
  如果超了，把 BoardConfig 里加 `LZMA_RAMDISK_TARGETS := recovery` 或裁剪 ramdisk。
- 产出的 recovery.img 要确认尾部有 `SEANDROIDENFORCE`（TWRP 6.0 的构建一般会自动加）。
- Odin 刷时用 tar（只含 recovery.img）。
