// SPDX-License-Identifier: MIT 
pragma solidity ^0.8.20;
// 声明 Solidity 编译器版本（Foundry 默认支持 0.8.x，这里选 0.8.20 兼容多数环境）

// 合约名称与文件名一致（Foundry 无强制要求，但建议规范）
contract HelloWorld {
    // 公共字符串变量：存储问候语，public 会自动生成 getter 函数
    string public greeting;

    // 构造函数：部署合约时传入初始问候语，仅执行一次
    constructor(string memory _initialGreeting) {
        greeting = _initialGreeting;
    }

    // 自定义函数：修改问候语（外部可调用）
    function setGreeting(string memory _newGreeting) public {
        greeting = _newGreeting;
    }

    // 自定义函数：获取问候语（与 public 变量自带的 getter 功能一致，仅作示例）
    function getGreeting() public view returns (string memory) {
        return greeting;
    }
}
