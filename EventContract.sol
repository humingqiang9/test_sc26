// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract EventExample {
    // Define events
    event Transfer(address indexed from, address indexed to, uint256 value);
    event Approval(address indexed owner, address indexed spender, uint256 value);
    event LogMessage(string message, uint256 timestamp);
    
    // Simple state variables for demonstration
    mapping(address => uint256) public balances;
    mapping(address => mapping(address => uint256)) public allowances;
    
    constructor() {
        balances[msg.sender] = 1000;
    }
    
    // Function that triggers Transfer event
    function transfer(address to, uint256 value) external {
        require(balances[msg.sender] >= value, "Insufficient balance");
        
        balances[msg.sender] -= value;
        balances[to] += value;
        
        // Emit the Transfer event
        emit Transfer(msg.sender, to, value);
        
        // Emit a LogMessage event as well
        emit LogMessage("Transfer executed", block.timestamp);
    }
    
    // Function that triggers Approval event
    function approve(address spender, uint256 value) external {
        allowances[msg.sender][spender] = value;
        
        // Emit the Approval event
        emit Approval(msg.sender, spender, value);
        
        // Emit a LogMessage event as well
        emit LogMessage("Approval granted", block.timestamp);
    }
    
    // Function that triggers multiple events
    function multiAction(address to, uint256 transferValue, address spender, uint256 approveValue) external {
        // Perform transfer
        if (transferValue > 0) {
            require(balances[msg.sender] >= transferValue, "Insufficient balance");
            
            balances[msg.sender] -= transferValue;
            balances[to] += transferValue;
            
            emit Transfer(msg.sender, to, transferValue);
        }
        
        // Perform approval
        if (spender != address(0)) {
            allowances[msg.sender][spender] = approveValue;
            emit Approval(msg.sender, spender, approveValue);
        }
        
        emit LogMessage("Multi-action completed", block.timestamp);
    }
}