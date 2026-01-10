# [PeerTube-Client] (PeerTube Client)

[![License: GPL v3](https://img.shields.io/badge/License-GPLv3-blue.svg)](LICENSE)
[![Build Status](https://img.shields.io/badge/build-passing-brightgreen)]()
[![Platform](https://img.shields.io/badge/platform-Android%20%7C%20iOS-lightgrey)]()

> 一个基于 [PeerTube 官方移动端应用](https://framagit.org/framasoft/peertube/mobile-application) 二次开发的增强版客户端。
> A customized PeerTube mobile client based on the official codebase.

## 📖 项目简介

[你的项目名称] 是一款开源的去中心化视频平台 PeerTube 的第三方移动端客户端。

本项目 Fork 自 Framasoft 的官方仓库 [peertube-mobile-application](https://framagit.org/framasoft/peertube/mobile-application)。在保留官方核心功能（如视频浏览、上传、多实例支持）的基础上，我们进行了[UI 美化 / 性能优化 / 新功能添加 / 本地化适配]。

## ✨ 主要特性与改进

相较于官方原版，本项目主要包含以下改进：

*   **🎨 界面优化**：[例如：重新设计的播放器 UI、更现代的深色模式、Material Design 3 风格适配]
*   **⚡ 功能增强**：[例如：支持后台播放、画中画模式、更强大的搜索过滤、手势操作]
*   **🌍 本地化适配**：[例如：完整的中文汉化支持、针对国内网络环境的优化]
*   **🔧 修复与优化**：[例如：修复了官方版在 Android 13 上的闪退问题、优化了列表加载速度]

## 📸 截图预览

| 首页浏览 | 播放详情 | 个人中心 |
| :----: | :----: | :----: |
| <img src="doc/home.png" width="200"/> | <img src="doc/player.png" width="200"/> | <img src="doc/profile.png" width="200"/> |


## 📥 下载安装

你可以通过以下方式获取最新版本：

*   **Android**: [下载 APK](Releases页面链接) | [Google Play (如果有)](链接)
*   **iOS**: [TestFlight (如果有)](链接) | [App Store (如果有)](链接)

## 🛠️ 本地构建与开发

本项目基于 **Flutter** 开发，构建前请确保环境已安装 Flutter SDK 和相应的 Android/iOS 开发环境。

**环境要求：**
*   Flutter SDK: `>=3.38.4`
*   Dart SDK: `>=3.8.1 <4.0.0`

1.  **克隆仓库**
    ```bash
    git clone https://github.com/your-username/your-repo-name.git
    cd your-repo-name
    ```

2.  **获取依赖**
    ```bash
    flutter pub get
    ```

3.  **代码生成**
    本项目使用了 `build_runner` 和 `freezed` 等代码生成工具，以及 `flutter_localizations`。
    初次运行或修改了相关文件后，需要执行以下命令生成代码：
    ```bash
    flutter pub run build_runner build --delete-conflicting-outputs
    flutter gen-l10n
    ```

4.  **运行项目**
    ```bash
    # 运行在连接的设备或模拟器上
    flutter run

    # 构建 APK
    flutter build apk
    ```

## 🤝 贡献指南

欢迎提交 Issue 或 Pull Request！
由于本项目是基于官方代码的修改版，请尽量保持代码结构的整洁，以便于后续合并上游代码。

## 📜 开源协议

本项目遵循 **GPL-3.0** 开源协议，与上游项目保持一致。
This project is licensed under the GPL-3.0 License.

## 🙏 致谢

感谢 [Framasoft](https://framasoft.org/) 团队开发了优秀的 PeerTube 及其移动端应用。
Base project: [https://framagit.org/framasoft/peertube/mobile-application](https://framagit.org/framasoft/peertube/mobile-application)