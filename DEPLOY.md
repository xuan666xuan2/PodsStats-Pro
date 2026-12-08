# 🚀 部署指南 - GitHub Actions 编译 IPA

## 步骤一：创建 GitHub 仓库

1. 打开 [GitHub](https://github.com)
2. 点击右上角 **+** → **New repository**
3. 填写信息：
   - Repository name: `PodsStats-Pro`
   - Description: `耳机使用统计应用`
   - 选择 **Public** 或 **Private**
   - **不要**勾选 "Add a README file"（我们已经有）
4. 点击 **Create repository**

## 步骤二：上传代码

### 方法 A：使用 Git 命令行（推荐）

```bash
# 进入项目目录
cd D:\harness\PodsStats-Pro

# 初始化 Git
git init

# 添加所有文件
git add .

# 提交
git commit -m "Initial commit: PodsStats Pro"

# 添加远程仓库（替换为你的 GitHub 用户名）
git remote add origin https://github.com/你的用户名/PodsStats-Pro.git

# 推送
git branch -M main
git push -u origin main
```

### 方法 B：使用 GitHub 网页上传

1. 进入你的仓库页面
2. 点击 **uploading an existing file**
3. 将整个 `PodsStats-Pro` 文件夹拖拽上传
4. 点击 **Commit changes**

## 步骤三：等待编译

1. 推送代码后，GitHub Actions 会自动开始编译
2. 点击仓库页面的 **Actions** 标签
3. 可以看到编译进度
4. 编译通常需要 5-10 分钟

## 步骤四：下载 IPA

### 从 Actions 下载

1. 编译完成后，点击对应的 workflow run
2. 滚动到页面底部 **Artifacts** 部分
3. 点击 **PodsStats-Pro-iPA** 下载

### 从 Releases 下载（main 分支）

1. 点击仓库页面的 **Releases**
2. 找到最新的 release
3. 下载 `.ipa` 文件

## 步骤五：安装到 iPhone

### 方法 A：使用 AltStore（推荐）

1. 在电脑上安装 [AltStore](https://altstore.io/)
2. 将 iPhone 连接到电脑
3. 打开 AltStore，点击 **+** → **Browse**
4. 选择下载的 `.ipa` 文件
5. 输入你的 Apple ID
6. 等待安装完成

### 方法 B：使用 Sideloadly

1. 下载 [Sideloadly](https://sideloadly.io/)
2. 将 iPhone 连接到电脑
3. 打开 Sideloadly
4. 拖拽 `.ipa` 文件到 Sideloadly
5. 输入你的 Apple ID
6. 点击 **Start**
7. 等待安装完成

### 方法 C：使用爱思助手

1. 打开爱思助手
2. 连接 iPhone
3. 点击 **应用游戏** → **安装本地应用**
4. 选择 `.ipa` 文件
5. 等待安装完成

## ⚠️ 注意事项

### 签名问题

由于是未签名应用，安装后需要：

1. 打开 iPhone **设置**
2. 进入 **通用** → **VPN与设备管理**
3. 找到你的开发者证书
4. 点击 **信任**

### 7天重签

使用免费 Apple ID 签名的应用需要每 7 天重新签名：

- AltStore 会自动重签（需要后台运行）
- Sideloadly 需要手动重新安装
- 建议使用付费开发者账号（$99/年）

### 编译失败处理

如果编译失败：

1. 检查 Actions 日志
2. 常见问题：
   - Swift 语法错误
   - 缺少依赖
   - Xcode 版本不兼容
3. 修复后重新推送代码即可

## 🎯 快速开始

```bash
# 一键部署命令
cd D:\harness\PodsStats-Pro
git init
git add .
git commit -m "Initial commit"
git remote add origin https://github.com/你的用户名/PodsStats-Pro.git
git branch -M main
git push -u origin main
```

然后等待 5-10 分钟，IPA 就会自动编译完成！

---

**有问题？联系极跃小甜柚 🍊**
