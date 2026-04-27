# 技能选择模拟器 - 微信小程序版

## 项目简介

这是一个基于微信小程序开发的技能随机分配系统，支持五子棋、台球和自定义三种技能分配模式。本项目是从鸿蒙系统版本改写而来，可在安卓和iOS系统上运行。

## 功能特性

### 1. 五子棋技能分配
- **技能总数**: 53个
- **分配规则**: 随机选择20个技能，每方10个
- **技能类型**: 主动、被动、大招、特殊
- **技能属性**: 冷却时间、能量消耗、使用次数限制

### 2. 台球技能分配
- **技能总数**: 17个
- **分配规则**: 随机选择10个技能，每方5个
- **技能类型**: 主动、被动、大招、特殊

### 3. 自定义技能分配
- **功能**: 用户完全自定义技能
- **支持**: 2-50个技能
- **输入项**: 技能名称、描述、类型

## 项目结构

```
miniprogram/
├── app.js                          # 小程序入口文件
├── app.json                        # 小程序全局配置
├── app.wxss                        # 小程序全局样式
├── project.config.json             # 项目配置文件
├── sitemap.json                    # 小程序索引配置
├── utils/                          # 工具函数
│   ├── gomokuSkill.js              # 五子棋技能数据模型
│   └── billiardsSkill.js           # 台球技能数据模型
└── pages/                          # 页面文件夹
    ├── index/                      # 首页
    │   ├── index.js
    │   ├── index.wxml
    │   ├── index.wxss
    │   └── index.json
    ├── gomoku-allocation/          # 五子棋技能分配页面
    │   ├── gomoku-allocation.js
    │   ├── gomoku-allocation.wxml
    │   ├── gomoku-allocation.wxss
    │   └── gomoku-allocation.json
    ├── billiards-mode/             # 台球模式介绍页面
    │   ├── billiards-mode.js
    │   ├── billiards-mode.wxml
    │   ├── billiards-mode.wxss
    │   └── billiards-mode.json
    ├── billiards-allocation/       # 台球技能分配页面
    │   ├── billiards-allocation.js
    │   ├── billiards-allocation.wxml
    │   ├── billiards-allocation.wxss
    │   └── billiards-allocation.json
    ├── custom-mode/                # 自定义模式设置页面
    │   ├── custom-mode.js
    │   ├── custom-mode.wxml
    │   ├── custom-mode.wxss
    │   └── custom-mode.json
    ├── custom-input/               # 自定义技能输入页面
    │   ├── custom-input.js
    │   ├── custom-input.wxml
    │   ├── custom-input.wxss
    │   └── custom-input.json
    └── custom-allocation/          # 自定义技能分配页面
        ├── custom-allocation.js
        ├── custom-allocation.wxml
        ├── custom-allocation.wxss
        └── custom-allocation.json
```

## 使用说明

### 1. 开发环境准备

1. 下载并安装[微信开发者工具](https://developers.weixin.qq.com/miniprogram/dev/devtools/download.html)
2. 注册微信小程序账号并获取AppID（可选，开发阶段可使用测试号）

### 2. 项目导入

1. 打开微信开发者工具
2. 选择"导入项目"
3. 选择 `miniprogram` 文件夹作为项目目录
4. 填写AppID（或使用测试号）
5. 点击"导入"

### 3. 运行和调试

- 在微信开发者工具中，项目会自动编译运行
- 可以在模拟器中预览效果
- 支持真机调试，扫描二维码即可在手机上测试

### 4. 发布上线

1. 在微信开发者工具中点击"上传"
2. 填写版本号和项目备注
3. 登录微信公众平台，提交审核
4. 审核通过后即可发布

## 核心算法

### 随机分配算法

```javascript
// 1. 随机打乱技能顺序
const shuffled = [...skills].sort(() => Math.random() - 0.5);

// 2. 选择指定数量
const selected = shuffled.slice(0, count);

// 3. 平均分配给两方
const player1Skills = selected.slice(0, count/2);
const player2Skills = selected.slice(count/2, count);
```

## 技术栈

- **前端框架**: 微信小程序原生框架
- **开发语言**: JavaScript
- **样式**: WXSS（类似CSS）
- **UI组件**: 微信小程序内置组件

## 与鸿蒙版本的差异

1. **UI框架**: 从ArkUI改为微信小程序WXML/WXSS
2. **路由导航**: 从@ohos.router改为wx.navigateTo
3. **状态管理**: 从@State装饰器改为Page的data对象
4. **提示框**: 从@ohos.promptAction改为wx.showToast
5. **数据模型**: 从TypeScript接口改为JavaScript对象

## 注意事项

1. 本项目需要在微信开发者工具中运行
2. 真机调试需要扫码授权
3. 发布前需要申请微信小程序账号
4. 部分功能可能需要用户授权

## 版本历史

- v1.0.0 (2024-04-27)
  - 完成从鸿蒙系统到微信小程序的改写
  - 实现五子棋、台球、自定义三种模式
  - 优化UI界面，适配移动端显示

## 开发者

本项目由华为云码道（CodeArts）代码智能体完成从鸿蒙系统到微信小程序的改写工作。

## 许可证

MIT License
