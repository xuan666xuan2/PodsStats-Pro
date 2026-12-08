# PodsStats Pro 🎧

> 耳机使用统计应用 - 会员功能全开版

## ✨ 功能特性

### 🎯 核心功能
- **耳机设备管理** - 添加/管理你的耳机（支持 Apple、Sony、Bose、Samsung、OPPO、vivo、小米、Razer、Sennheiser、Shokz 等品牌）
- **使用时长统计** - 追踪每个耳机的使用时长
- **耳机电量显示** - 实时显示连接耳机的电量
- **年度回顾** - 类似 Spotify Wrapped 的年度使用总结
- **设备分享** - 生成分享海报
- **耳机价格查询** - 查看各款耳机价格
- **视觉效果** - 粒子特效、重力感应、自定义背景色
- **6级会员系统** - 所有功能已解锁

### 👑 会员特权（全开）
- ✅ 完整设备管理
- ✅ 高级统计
- ✅ 完整数据
- ✅ 数据导出
- ✅ 年度回顾
- ✅ 自定义主题
- ✅ Beta 功能
- ✅ 永久有效

## 📱 界面预览

### 首页 - 仪表盘
- 会员状态卡片
- 总览统计（总时长、本周、设备数）
- 日均使用
- 本周使用趋势图表

### 设备页
- 设备列表展示
- 电量显示
- 使用时长统计
- 添加新设备

### 统计页
- 总使用时长
- 设备使用占比
- 品牌分布
- 每日使用趋势

### 年度回顾
- 总使用时长
- 最常用设备
- 使用天数
- 高峰时段
- 月度趋势
- 品牌偏好

### 个人中心
- 会员信息
- 数据统计
- 会员特权
- 功能菜单

## 🚀 编译方法

### 方法一：GitHub Actions（推荐）

1. Fork 或上传此项目到你的 GitHub
2. 推送到 `main` 分支
3. GitHub Actions 会自动编译并生成 IPA
4. 在 Actions 页面下载 IPA 文件

### 方法二：本地编译（需要 Mac）

1. 安装 [Xcode 15+](https://developer.apple.com/xcode/)
2. 安装 xcodegen：
   ```bash
   brew install xcodegen
   ```
3. 生成 Xcode 项目：
   ```bash
   xcodegen generate
   ```
4. 打开项目：
   ```bash
   open PodsStats-Pro.xcodeproj
   ```
5. 选择你的开发团队
6. 编译运行

## 📦 项目结构

```
PodsStats-Pro/
├── .github/
│   └── workflows/
│       └── build.yml          # GitHub Actions 配置
├── PodsStats-Pro/
│   ├── Models/
│   │   └── HeadphoneDevice.swift
│   ├── Services/
│   │   ├── MembershipService.swift
│   │   └── DeviceService.swift
│   ├── Views/
│   │   ├── ContentView.swift
│   │   ├── DeviceListView.swift
│   │   ├── StatisticsView.swift
│   │   ├── AnnualRecapView.swift
│   │   └── ProfileView.swift
│   ├── Assets.xcassets/
│   ├── Info.plist
│   └── PodsStatsProApp.swift
├── project.yml                # xcodegen 配置
└── README.md
```

## 🛠️ 技术栈

- **SwiftUI** - 现代 UI 框架
- **Combine** - 响应式编程
- **iOS 16.0+** - 最低支持版本
- **Swift 5.9** - 编程语言版本

## 📝 注意事项

1. 此版本为学习研究用途
2. 会员功能已全开，无需订阅
3. 数据存储在本地，不上传服务器
4. 支持 iPhone 和 iPad

## 🎨 自定义

### 修改主题色
编辑 `Assets.xcassets/AccentColor.colorset/Contents.json`

### 添加新品牌
编辑 `AddDeviceView.swift` 中的 `brands` 数组

### 修改会员等级
编辑 `MembershipService.swift` 中的 `membershipLevel`

## 📄 License

MIT License - 仅供学习研究使用

---

**Made with ❤️ by 极跃小甜柚**
