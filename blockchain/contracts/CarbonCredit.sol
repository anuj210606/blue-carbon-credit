// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract CarbonCredit {
    string public name = "Carbon Credit";
    uint256 public totalSupply;
    
    mapping(address => uint256) public balances;
    
    function mint(address to, uint256 amount) public {
        totalSupply += amount;
        balances[to] += amount;
    }
}
