# 🚀 DApp 部署完整指南

本指南将帮助你将 FIL/BZZ 算力投资 DApp 部署到 GitHub 并上线到 Vercel。

## 📋 前置准备

### 1. 安装 Node.js

访问 [Node.js 官网](https://nodejs.org/) 下载并安装 LTS 版本（推荐 v20+）。

安装完成后验证：
```bash
node --version
npm --version
```

### 2. 准备 MetaMask 钱包

1. 安装 [MetaMask 浏览器插件](https://metamask.io/)
2. 创建或导入钱包
3. **重要**：切换到 Sepolia 测试网
4. 获取测试币：
   - 访问 [Sepolia Faucet](https://sepoliafaucet.com/)
   - 输入你的钱包地址，领取测试 ETH

### 3. 获取 GitHub Token

1. 访问 [GitHub Settings > Developer settings > Personal access tokens](https://github.com/settings/tokens)
2. 点击 "Generate new token (classic)"
3. 勾选权限：`repo`, `workflow`
4. 生成后复制 token（只显示一次）

---

## 🔧 部署步骤

### 第一步：在 GitHub 创建仓库

#### 方法 A：使用 GitHub 网页（推荐新手）

1. 访问 [github.com/new](https://github.com/new)
2. 仓库名：`fil-bzz-dapp`
3. 设为 **Public**
4. **不要** 勾选 "Add a README file"
5. 点击 "Create repository"

#### 方法 B：使用命令行

```bash
# 设置 Git 全局配置（首次使用需要）
git config --global user.name "高翔"
git config --global user.email "your-email@example.com"

# 初始化本地 Git 仓库
cd fil-bzz-dapp
git init
git add .
git commit -m "Initial commit: FIL/BZZ DApp"

# 添加远程仓库（替换 YOUR_TOKEN 为你的 GitHub token）
git remote add origin https://YOUR_TOKEN@github.com/gpgpt1999/fil-bzz-dapp.git

# 推送代码
git branch -M main
git push -u origin main
```

---

### 第二步：安装项目依赖

```bash
cd fil-bzz-dapp
npm install
```

如果安装缓慢，可以使用淘宝镜像：
```bash
npm config set registry https://registry.npmmirror.com
npm install
```

---

### 第三步：配置环境变量

```bash
# 复制环境变量示例文件
cp .env.example .env

# 编辑 .env 文件，填入你的配置
```

**.env 文件内容示例：**
```env
# Sepolia 测试网 RPC
SEPOLIA_RPC_URL=https://rpc.sepolia.org

# 你的钱包私钥（不要泄露！）
PRIVATE_KEY=你的 metaMask 私钥（不带 0x 前缀）

# 合约地址（部署后填写）
CONTRACT_ADDRESS=
```

⚠️ **安全警告**：
- `.env` 文件包含私钥，**绝对不要**提交到 GitHub
- 项目已配置 `.gitignore` 自动忽略 `.env`

---

### 第四步：部署智能合约

```bash
# 编译合约
npx hardhat compile

# 部署到 Sepolia 测试网
npx hardhat run scripts/deploy.js --network sepolia
```

部署成功后会输出：
```
✅ ComputePower deployed to: 0x1234567890abcdef...
```

**复制合约地址，更新到以下两个文件：**

1. `.env` 文件：
```env
CONTRACT_ADDRESS=0x1234567890abcdef...
```

2. `src/utils/config.js` 文件：
```javascript
CONTRACT_ADDRESS: '0x1234567890abcdef...'
```

---

### 第五步：验证合约（可选但推荐）

在 Etherscan 上验证合约源码：

```bash
# 需要先获取 Etherscan API Key
# 访问 https://sepolia.etherscan.io/myapikey 申请

npx hardhat verify --network sepolia 你的合约地址
```

---

### 第六步：部署前端到 Vercel

#### 方法 A：使用 Vercel 网页（最简单）

1. 访问 [vercel.com](https://vercel.com)
2. 使用 GitHub 账号登录
3. 点击 "Add New Project"
4. 选择 `fil-bzz-dapp` 仓库
5. 点击 "Deploy"
6. 等待构建完成（约 2-3 分钟）

#### 方法 B：使用 Vercel CLI

```bash
# 安装 Vercel CLI
npm i -g vercel

# 登录 Vercel
vercel login

# 部署
vercel --prod
```

部署成功后会获得一个链接，例如：
```
✅ Production: https://fil-bzz-dapp.vercel.app
```

---

### 第七步：配置环境变量到 Vercel

1. 访问你的 Vercel 项目面板
2. 进入 "Settings" > "Environment Variables"
3. 添加以下变量：
   - `VITE_CONTRACT_ADDRESS`: 你的合约地址
4. 重新部署使配置生效

---

## ✅ 完成检查清单

- [ ] GitHub 仓库已创建并推送代码
- [ ] 依赖安装成功
- [ ] `.env` 文件配置完成
- [ ] 智能合约部署到 Sepolia
- [ ] 合约地址已更新到配置文件
- [ ] Vercel 部署成功并可访问
- [ ] 能够连接钱包
- [ ] 能够购买算力（测试网）

---

## 🔗 相关链接

- **Sepolia 浏览器**: https://sepolia.etherscan.io
- **获取测试币**: https://sepoliafaucet.com/
- **Vercel 控制台**: https://vercel.com/dashboard
- **MetaMask 下载**: https://metamask.io/

---

## ⚠️ 常见问题

### Q: 部署合约失败怎么办？

A: 检查以下几点：
1. 确保钱包有 Sepolia ETH（至少 0.1 ETH）
2. 确认 `PRIVATE_KEY` 配置正确
3. 检查 RPC URL 是否可访问
4. 尝试更换 RPC：`https://cloudflare-eth.com`

### Q: 前端无法连接钱包？

A: 
1. 确保安装了 MetaMask 插件
2. 切换到 Sepolia 网络
3. 刷新页面重试
4. 检查浏览器控制台错误信息

### Q: Vercel 部署失败？

A:
1. 查看构建日志定位错误
2. 确认 `package.json` 脚本正确
3. 检查 Node.js 版本兼容性
4. 尝试本地运行 `npm run build` 看是否成功

---

## 🎉 恭喜！

你的 DApp 已经成功部署上线！现在可以：
- 分享你的 Vercel 链接给朋友
- 在测试网上测试所有功能
- 基于此模板开发更多功能

**下一步建议**：
- 添加收益提取功能
- 增加投资排行榜
- 集成 The Graph 查询数据
- 添加多语言支持

---

**作者**: 高翔 (@gpgpt1999)  
**日期**: 2026 年 3 月
