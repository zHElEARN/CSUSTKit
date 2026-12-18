# CSUSTKit

CSUSTKit 是面向长沙理工大学校园服务的 Swift 库，支持 iOS 13.0 及 macOS 12.0 以上系统。

支持校园网直连与 WebVPN，覆盖统一身份认证、教务系统、网络教学平台、超星学习通、大学物理实验平台与校园卡六套业务系统，提供跨系统免登录，以及课表、成绩、考试、空闲教室、作业测验与宿舍电量等查询能力。

## 快速体验

安装 Swift 6.0 及以上工具链后，在仓库根目录运行交互示例：

```bash
swift run CSUSTKitExample
```

账号和密码可以在运行时输入，也可以设为环境变量或写入仓库根目录的 `.env` 文件：

```dotenv
CSUST_AUTHSERVER_USERNAME=统一认证用户名
CSUST_AUTHSERVER_PASSWORD=统一认证密码
```

完整示例源码位于 [Examples/CSUSTKitExample/](Examples/CSUSTKitExample/)，包含统一认证登录、各子系统查询与 WebVPN 工具演示。

## 接入项目

通过 Swift Package Manager 接入，在 `Package.swift` 中添加依赖：

```swift
dependencies: [
    .package(url: "https://github.com/zHElEARN/CSUSTKit.git", from: "3.0.0")
]
```

也可以在 Xcode 中选择 `File -> Add Package Dependencies...`，输入 `https://github.com/zHElEARN/CSUSTKit.git` 并添加 `CSUSTKit`。

完整 API 文档见 [CSUSTKit 文档](https://zhelearn.github.io/CSUSTKit/documentation/csustkit/)。

## 相关项目

| 仓库 | 说明 |
| --- | --- |
| [CSUSTPlanet](https://github.com/zHElEARN/CSUSTPlanet) | 云岭星球 iOS、iPadOS 与 macOS 客户端 |
| [CSUSTPlanet-Android](https://github.com/zHElEARN/CSUSTPlanet-Android) | 云岭星球 Android 客户端 |
| [CSUSTKit](https://github.com/zHElEARN/CSUSTKit) | 长沙理工大学校园服务 Swift 库 |
| [csustkit-rs](https://github.com/zHElEARN/csustkit-rs) | 长沙理工大学校园服务 Rust 库 |
| [go-csust-planet](https://github.com/zHElEARN/go-csust-planet) | 云岭星球配套后端服务与管理后台 |
| [csust-planet-share](https://github.com/zHElEARN/csust-planet-share) | 云岭星球官网与多端下载分享页 |

## 贡献

欢迎为 CSUSTKit 做出贡献，你可以 Fork 本仓库，完成修改后提交 Pull Request。

如果你在使用过程中遇到问题或有改进建议，也欢迎提交 Issue。

## 许可证

本项目采用 [MIT License](LICENSE) 开源。

---

_免责声明: 本项目仅供学习与技术研究使用，请勿用于任何非法用途。在使用过程中请遵守学校相关网络安全规定。_
