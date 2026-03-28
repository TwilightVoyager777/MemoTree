# MemoTree

[English](./README.md) | [中文](./README_CN.md)

![Swift](https://img.shields.io/badge/Swift-5.9-FA7343?logo=swift&logoColor=white)
![iOS](https://img.shields.io/badge/iOS-16.0+-000000?logo=apple&logoColor=white)
![SwiftUI](https://img.shields.io/badge/SwiftUI-4.0-0D96F6?logo=swift&logoColor=white)
![Xcode](https://img.shields.io/badge/Xcode-15+-1575F9?logo=xcode&logoColor=white)
![License](https://img.shields.io/badge/License-MIT-green)

> 一款面向年轻城市漫步者的 iOS 应用 —— 融合社交发现、AR 导航与成就徽章系统，让每一次漫步都成为有意义的探索。

---

## 架构图

```
┌─────────────────────────────────────────┐
│           iOS 客户端 (SwiftUI)           │
│                                         │
│  ┌──────────┐  ┌──────────┐  ┌───────┐ │
│  │  发现路线 │  │  地图导航 │  │AR扫描 │ │
│  │  RouteList│  │  MapKit  │  │ ARKit │ │
│  └──────────┘  └──────────┘  └───────┘ │
│  ┌──────────┐  ┌──────────┐  ┌───────┐ │
│  │  创建路线 │  │  社区讨论 │  │ 成就  │ │
│  │  编辑器  │  │ 评论系统 │  │ 徽章  │ │
│  └──────────┘  └──────────┘  └───────┘ │
│                                         │
│       服务层（Combine / async）          │
│  AuthService · RouteService · Network   │
│  LocationManager · ARNavigationManager  │
└────────────────────┬────────────────────┘
                     │ HTTP/REST
                     │ localhost:8080/api
                     ▼
┌─────────────────────────────────────────┐
│         后端服务（Spring Boot）           │
│                                         │
│  /api/auth/*   /api/routes/*            │
│  /api/user/*                            │
│                                         │
│           MySQL / PostgreSQL            │
└─────────────────────────────────────────┘
```

---

## 目录结构

```
MemoTree/
├── MemoTree.xcodeproj/         # Xcode 工程文件
├── MemoTree/                   # 应用源码
│   ├── MemoTreeApp.swift       # 应用入口
│   ├── Models/                 # 数据模型
│   │   ├── User.swift          # 用户与认证模型
│   │   ├── Route.swift         # 路线与打卡点模型
│   │   ├── Badge.swift         # 成就徽章模型
│   │   └── AttractionInfo.swift
│   ├── Services/               # 业务逻辑与网络层
│   │   ├── NetworkService.swift      # URLSession + Combine HTTP 客户端
│   │   ├── AuthService.swift         # JWT 认证与会话管理
│   │   ├── RouteService.swift        # 路线增删改查与搜索
│   │   ├── LocationManager.swift     # CoreLocation 位置管理
│   │   ├── ARNavigationManager.swift # ARKit 导航管理
│   │   ├── BadgeManager.swift        # 成就追踪
│   │   └── ImageRecognitionService.swift # CoreML 图像识别
│   ├── Views/                  # SwiftUI 视图
│   │   ├── Auth/               # 登录 · 注册 · 引导 · 教程
│   │   ├── Discover/           # 精选路线 · 滑动卡片
│   │   ├── Map/                # 地图视图 · CoreML
│   │   ├── Create/             # 路线编辑器与预览
│   │   ├── Discuss/            # 社区动态
│   │   ├── Profile/            # 用户资料与设置
│   │   ├── Badge/              # 徽章收藏与详情
│   │   ├── Route/              # 路线详情 · AR 导航
│   │   ├── AR/                 # AR 扫描 · 相机
│   │   └── MainTabView.swift   # 底部标签栏
│   ├── Extensions/             # Swift 扩展
│   └── Assets.xcassets/        # 图片与配色资源
├── MemoTreeTests/              # 单元测试
├── MemoTreeUITests/            # UI 测试
├── README.md                   # 英文说明
└── BUGFIX.md                   # 前后端类型对齐修复记录
```

---

## 功能一览

| 标签页 | 功能 | 核心技术 |
|--------|------|---------|
| 发现 | 浏览精选与热门路线、滑动卡片 | SwiftUI, RouteService |
| 地图 | 路线叠加的交互式地图 | MapKit, CoreLocation |
| 创建 | 带打卡点的路线编辑器与预览 | SwiftUI 表单 |
| 讨论 | 社区帖子与评论 | NetworkService |
| 我的 | 用户统计、徽章、设置 | AuthService |
| AR | 扫描景点、逐段 AR 导航 | ARKit, CoreML, RealityKit |
| 徽章 | 游戏化成就体系 | BadgeManager |

---

## 快速开始

### 环境要求
- Xcode 15+
- iOS 16+ 设备或模拟器
- 后端运行于 `http://localhost:8080`（Spring Boot）

### 启动后端
```bash
# 在 Spring Boot 项目目录中执行
./mvnw spring-boot:run
# 启动在 8080 端口，自动初始化测试用户（admin / walker / explorer）
```

### 启动 iOS 应用
```bash
# 打开 Xcode 工程
open MemoTree.xcodeproj
```
选择模拟器或真实设备，按 **⌘R** 运行。

应用默认连接 `http://localhost:8080/api`（配置位于 `NetworkService.swift`）。

---

## 技术栈

| 层级 | 技术 |
|------|------|
| UI 框架 | SwiftUI 4 |
| 响应式 | Combine |
| 地图 | MapKit + CoreLocation |
| AR | ARKit + RealityKit |
| 机器学习 | CoreML |
| 网络 | URLSession（REST/JSON） |
| 认证 | JWT（Bearer Token 存储于 UserDefaults） |
| 后端（独立项目） | Spring Boot + MySQL |

---

## 许可证

[MIT](./LICENSE) © 2025 MemoTree
