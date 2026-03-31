# ⚡ 5 分钟快速部署指南

## 🎯 最简步骤（零经验适用）

### 1️⃣ 创建 GitHub 仓库（1 分钟）

访问 https://github.com/new
- 仓库名：**fil-bzz-dapp**
- Public ✅
- 不要加 README
- 点击 **Create repository**

---

### 2️⃣ 上传代码（2 分钟）

在刚创建的页面，找到 **"uploading an existing file"** 链接，点击后：

1. 将整个 `fil-bzz-dapp` 文件夹拖到浏览器
2. 填写提交信息："Initial commit"
3. 点击 **Commit changes**

或者使用命令行（推荐）：
```bash
cd fil-bzz-dapp
git init
git add .
git commit -m "Initial commit"
git remote add origin https://github.com/gpgpt1999/fil-bzz-dapp.git
git branch -M main
git push -u origin main
```

---

### 3️⃣ 配置环境变量（1 分钟）

在项目根目录创建 `.env` 文件，内容如下：

```
VITE_CONTRACT_ADDRESS=0x0000000000000000000000000000000000000000
```

（合约地址在部署智能合约后更新）

### 4️⃣ 部署到 Vercel（2 分钟）

1. 访问 https://vercel.com/new
2. 用 GitHub 登录
3. 导入 `fil-bzz-dapp` 仓库
4. 点击 **Deploy**
5. 等待 2 分钟完成

✅ 完成！你会获得一个类似 `https://fil-bzz-dapp.vercel.app` 的链接

---

## 🔧 后续配置（可选）

### 部署智能合约

```bash
# 安装依赖
npm install

# 配置环境变量
copy .env.example .env
# 编辑 .env 填入你的私钥

# 部署合约
npx hardhat run scripts/deploy.js --network sepolia
```

### 更新合约地址

部署后复制合约地址，修改：
- `.env` 文件的 `CONTRACT_ADDRESS`
- `src/utils/config.js` 的 `CONTRACT_ADDRESS`

然后重新部署到 Vercel。

---

## 📞 需要帮助？

查看完整文档：**DEPLOY_GUIDE.md**

---

**高翔 | 2026**
