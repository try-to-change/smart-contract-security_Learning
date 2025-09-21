// SPDX-License-Identifier: MIT 
pragma solidity ^0.8.20;

// 引入 Foundry 标准测试库（提供断言、测试框架等工具）
import "forge-std/Test.sol";
// 引入要测试的合约（路径为项目内相对路径）
import "../src/HelloWorld.sol";

// 测试合约需继承 Test 类
contract HelloWorldTest is Test {
    // 声明一个 HelloWorld 类型的变量，用于存储合约实例
    HelloWorld public helloWorld;

    // setUp() 函数：测试前自动执行，用于初始化合约实例
    function setUp() public {
        // 部署 HelloWorld 合约，传入初始问候语“Hello, Forge!”
        helloWorld = new HelloWorld("Hello, Forge!");
    }

    // 测试用例1：验证初始问候语是否正确（函数名建议以 test 开头）
    function testInitialGreeting() public view {
        // 调用合约的 getGreeting() 函数，获取当前值
        string memory initialGreeting = helloWorld.getGreeting();
        // 使用断言：判断初始值是否等于预期（assertEq 是 Test 类提供的相等断言）
        assertEq(initialGreeting, "Hello, Forge!");
    }

    // 测试用例2：验证 setGreeting() 函数能否修改问候语
    function testSetGreeting() public {
        // 调用 setGreeting() 函数，传入新问候语“Hi, Web3!”
        helloWorld.setGreeting("Hi, Web3!");
        // 获取修改后的值
        string memory newGreeting = helloWorld.getGreeting();
        // 断言：修改后的值是否符合预期
        assertEq(newGreeting, "Hi, Web3!");
    }
}
