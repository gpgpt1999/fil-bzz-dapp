# 📁 项目结构说明

```
fil-bzz-dapp/
├── 📄 README.md              # 项目说明文档
├── 📄 QUICKSTART.md          # 5 分钟快速部署指南
├── 📄 DEPLOY_GUIDE.md        # 详细部署教程
├── 📄 PROJECT_STRUCTURE.md   # 项目结构说明（本文件）
│
├── ⚙️ 配置文件
├ ├── package.json           # NPM 依赖配置
├ ├── vite.config.js         # Vite 构建配置
├ ├── tailwind.config.js     # TailwindCSS 配置
├ ├── postcss.config.js      # PostCSS 配置
├ ├── hardhat.config.js      # Hardhat 智能合约配置
├ ├── vercel.json            # Vercel 部署配置
├ ├── .gitignore             # Git 忽略文件
└ └── .env.example           # 环境变量示例（需复制为.env）
│
├── 📜 智能合约
│ └── contracts/
│     └── ComputePower.sol   # FIL/BZZ算力质押合约
│
├── 🚀 部署脚本
│ └── scripts/
│     └── deploy.js          # 合约部署脚本
│
├── 🎨 前端源码
│ └── src/
│     ├── main.jsx           # React 入口文件
│     ├── App.jsx            # 主应用组件（完整 UI）
│     ├── index.css          # 全局样式（深色科技风）
│     └── utils/
│         └── config.js      # DApp 配置文件
│
├── 🌐 网页入口
│ └── index.html             # HTML 模板
│
└── 🛠️ 部署脚本
    ├── deploy-to-github.sh   # Linux/Mac部署脚本
    └── deploy-to-github.bat  # Windows 部署脚本
```

---

## 📋 文件功能说明

### 核心文档
| 文件 | 用途 |
|------|------|
| README.md | 项目介绍、技术栈、功能特性 |
| QUICKSTART.md | **推荐先看** - 5 分钟极简部署指南 |
| DEPLOY_GUIDE.md | 完整部署教程，包含常见问题解答 |

### 配置文件
| 文件 | 作用 |
|------|------|
| package.json | 定义项目依赖和 npm 脚本 |
| hardhat.config.js | 配置 Solidity 版本、测试网 RPC |
| vercel.json | Vercel 自动部署规则 |
| .env.example | 环境变量模板（私钥、RPC 等） |

### 智能合约
| 文件 | 功能 |
|------|------|
| ComputePower.sol | 核心业务合约：购买算力、计算收益、提取本金 |

**合约功能：**
- ✅ USDT 支付购买 FIL/BZZ 算力
- ✅ 按日计算收益（0.0371%）
- ✅ 90 天合约周期
- ✅ 随时领取收益
- ✅ 到期提取本金
- ✅ 紧急提款机制（仅所有者）

### 前端组件
| 文件 | 说明 |
|------|------|
| App.jsx | 完整的应用界面，包含：钱包连接、产品展示、投资状态、收益显示 |
| index.css | 深色科技风样式，渐变背景、发光效果、卡片动画 |
| config.js | 合约地址、网络配置、产品参数 |

**UI 特性：**
- 🎨 深色主题 + 蓝紫渐变
- 💫 卡片悬浮动画
- ✨ 按钮发光效果
- 📱 响应式设计（手机/PC 适配）
- 🔗 MetaMask 钱包集成

---

## 🔧 npm 脚本命令

```bash
# 开发模式
npm run dev              # 启动本地开发服务器 (http://localhost:3000)

# 构建生产版本
npm run build            # 打包到 dist 目录
npm run preview          # 预览生产构建

# 智能合约
npx hardhat compile      # 编译 Solidity 合约
npx hardhat test         # 运行测试
npx hardhat console      # 打开 Hardhat 控制台

# 部署
npm run deploy:sepolia   # 部署到 Sepolia 测试网
npm run deploy:amoy      # 部署到 Polygon Amoy
```

---

## 🌐 网络配置

### 支持的测试网

| 网络 | Chain ID | RPC URL | 浏览器 |
|------|----------|---------|--------|
| Sepolia | 11155111 | https://rpc.sepolia.org | sepolia.etherscan.io |
| Polygon Amoy | 80002 | https://rpc-amoy.polygon.technology | amoy.polygonscan.com |

### USDT 代币地址（Sepolia）
```
0x7169D9C33B3e9c2116E11a5d8B213e67477F5d6B
```

---

## 📦 依赖包说明

### 前端依赖
- **react/react-dom**: UI 框架
- **viem/wagmi**: Web3 钱包连接库
- **lucide-react**: 图标库
- **tailwindcss**: CSS 框架

### 开发依赖
- **vite**: 快速构建工具
- **hardhat**: Ethereum 开发环境
- **@openzeppelin/contracts**: 安全合约标准库
- **dotenv**: 环境变量管理

---

## 🔐 安全提示

⚠️ **重要安全规则：**

1. **永远不要**将 `.env` 文件提交到 GitHub
2. **永远不要**在公开场合泄露私钥
3. 测试网使用独立钱包，不要与主网混用
4. 生产环境部署前必须进行合约审计

---

## 📞 下一步

1. ✅ 阅读 `QUICKSTART.md` 开始部署
2. 📖 遇到问题查看 `DEPLOY_GUIDE.md`
3. 🚀 部署成功后访问 Vercel 链接测试

---

**作者**: 高翔 (@gpgpt1999)  
**版本**: 1.0.0  
**日期**: 2026 年 3 月
