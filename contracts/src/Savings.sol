// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract Savings {
    mapping(address => uint256) public balances;
    
    event Saved(address indexed from, uint256 amount);
    event Withdrawn(address indexed from, uint256 amount);
    
    
    function save() external payable {
      require(msg.value > 0, "Value cannot be zero");
      
      balances[msg.sender] += msg.value;
      emit Saved(msg.sender, msg.value);
    }

    function withdraw(uint256 Amount) external {
      require(Amount > 0, "Amount cannot be zero");
      require(balances[msg.sender] >= Amount, "Insufficient balances");

      emit Withdrawn(msg.sender, Amount);
      balances[msg.sender] -= Amount;

      (bool ok, ) = msg.sender.call{value: Amount}("");
      require(ok ,"withdraw failed");
    }

    function getBalance(address who) public view returns(uint256) {
      return balances[who];
    }
}