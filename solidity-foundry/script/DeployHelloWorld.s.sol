// SPDX-License-Identifier: MIT 
pragma solidity ^0.8.20;

import "forge-std/Script.sol";
import "../src/HelloWorld.sol";

// 部署脚本需继承 Script 类
contract DeployHelloWorld is Script {
    function run() public {
        // 1. 选择一个测试账户作为部署者（使用 anvil 显示的第一个账户私钥，需加 0x 前缀）
        uint256 deployerPrivateKey = vm.envUint("PRIVATE_KEY"); // 从环境变量读取私钥（更安全）
        // 2. 激活部署者账户（vm.startBroadcast() 是 Script 类的核心函数，用于发送交易）
        vm.startBroadcast(deployerPrivateKey);
        
        // 3. 部署合约，传入初始问候语“Hello, Deploy!”
        new HelloWorld("Hello, Deploy!");
        
        // 4. 结束部署（发送交易到本地节点）
        vm.stopBroadcast();
    }
}
