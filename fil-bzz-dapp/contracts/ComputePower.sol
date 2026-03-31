// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/token/ERC20/IERC20.sol";
import "@openzeppelin/contracts/security/ReentrancyGuard.sol";
import "@openzeppelin/contracts/access/Ownable.sol";

/**
 * @title ComputePower
 * @dev FIL/BZZ 算力投资合约
 */
contract ComputePower is ReentrancyGuard, Ownable {
    
    // 产品类型
    enum ProductType { FIL, BZZ }
    
    // 产品信息结构
    struct Product {
        uint256 price; // 价格 (USDT)
        uint256 duration; // 周期 (天)
        uint256 dailyYield; // 日收益率 (basis points, 100 = 1%)
        bool active;
    }
    
    // 用户投资信息
    struct Investment {
        uint256 amount; // 投资金额
        uint256 startTime; // 开始时间
        uint256 totalEarned; // 累计收益
        uint256 claimedAmount; // 已提取收益
        bool exists;
    }
    
    // USDT 代币地址 (Sepolia 测试网)
    address public constant USDT_ADDRESS = 0x7169D9C33B3e9c2116E11a5d8B213e67477F5d6B;
    
    // 产品价格配置
    uint256 public constant FIL_PRICE = 300 * 10^6; // 300 USDT (6 decimals)
    uint256 public constant BZZ_PRICE = 500 * 10^6; // 500 USDT (6 decimals)
    uint256 public constant DURATION = 90 days;
    uint256 public constant DAILY_YIELD = 371; // 0.0371% = 371 basis points
    
    // 产品映射
    mapping(ProductType => Product) public products;
    
    // 用户投资映射
    mapping(address => mapping(ProductType => Investment)) public investments;
    
    // 事件
    event PowerPurchased(address indexed user, ProductType productType, uint256 amount);
    event YieldClaimed(address indexed user, ProductType productType, uint256 amount);
    event Withdrawn(address indexed user, uint256 amount);
    
    constructor() Ownable(msg.sender) {
        // 初始化 FIL 产品
        products[ProductType.FIL] = Product({
            price: FIL_PRICE,
            duration: DURATION,
            dailyYield: DAILY_YIELD,
            active: true
        });
        
        // 初始化 BZZ 产品
        products[ProductType.BZZ] = Product({
            price: BZZ_PRICE,
            duration: DURATION,
            dailyYield: DAILY_YIELD,
            active: true
        });
    }
    
    /**
     * @dev 购买算力
     * @param productType 产品类型
     */
    function purchasePower(ProductType productType) external nonReentrant {
        require(products[productType].active, "Product not active");
        
        Product memory product = products[productType];
        Investment storage investment = investments[msg.sender][productType];
        
        // 转移 USDT
        IERC20(USDT_ADDRESS).transferFrom(msg.sender, address(this), product.price);
        
        // 更新或创建投资记录
        if (investment.exists) {
            investment.amount += product.price;
        } else {
            investment.amount = product.price;
            investment.startTime = block.timestamp;
            investment.exists = true;
        }
        
        emit PowerPurchased(msg.sender, productType, product.price);
    }
    
    /**
     * @dev 计算可领取的收益
     * @param user 用户地址
     * @param productType 产品类型
     * @return 可领取收益
     */
    function calculateYield(address user, ProductType productType) external view returns (uint256) {
        Investment memory investment = investments[user][productType];
        if (!investment.exists) return 0;
        
        Product memory product = products[productType];
        
        // 检查是否到期
        if (block.timestamp >= investment.startTime + product.duration) {
            uint256 totalYield = (investment.amount * product.dailyYield * (product.duration / 1 days)) / 10000;
            return totalYield - investment.claimedAmount;
        }
        
        // 按天计算已过时间的收益
        uint256 elapsedDays = (block.timestamp - investment.startTime) / 1 days;
        uint256 currentYield = (investment.amount * product.dailyYield * elapsedDays) / 10000;
        
        return currentYield > investment.claimedAmount ? currentYield - investment.claimedAmount : 0;
    }
    
    /**
     * @dev 领取收益
     * @param productType 产品类型
     */
    function claimYield(ProductType productType) external nonReentrant {
        Investment storage investment = investments[msg.sender][productType];
        require(investment.exists, "No investment");
        
        uint256 yieldAmount = this.calculateYield(msg.sender, productType);
        require(yieldAmount > 0, "No yield to claim");
        
        investment.claimedAmount += yieldAmount;
        investment.totalEarned += yieldAmount;
        
        // 转移 USDT 收益
        IERC20(USDT_ADDRESS).transfer(msg.sender, yieldAmount);
        
        emit YieldClaimed(msg.sender, productType, yieldAmount);
    }
    
    /**
     * @dev 提取本金 (到期后)
     * @param productType 产品类型
     */
    function withdrawPrincipal(ProductType productType) external nonReentrant {
        Investment storage investment = investments[msg.sender][productType];
        require(investment.exists, "No investment");
        
        Product memory product = products[productType];
        require(block.timestamp >= investment.startTime + product.duration, "Not matured yet");
        
        uint256 principal = investment.amount;
        investment.amount = 0;
        investment.exists = false;
        
        IERC20(USDT_ADDRESS).transfer(msg.sender, principal);
        
        emit Withdrawn(msg.sender, principal);
    }
    
    /**
     * @dev 获取投资信息
     * @param user 用户地址
     * @param productType 产品类型
     */
    function getInvestment(address user, ProductType productType) external view returns (
        uint256 amount,
        uint256 startTime,
        uint256 totalEarned,
        uint256 claimedAmount,
        bool exists
    ) {
        Investment memory investment = investments[user][productType];
        return (
            investment.amount,
            investment.startTime,
            investment.totalEarned,
            investment.claimedAmount,
            investment.exists
        );
    }
    
    /**
     * @dev 紧急提款 (仅所有者)
     * @param token 代币地址
     * @param amount 金额
     */
    function emergencyWithdraw(address token, uint256 amount) external onlyOwner {
        IERC20(token).transfer(owner(), amount);
    }
}
