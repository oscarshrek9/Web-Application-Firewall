// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

import "@openzeppelin/contracts/security/ReentrancyGuard.sol";
import "@openzeppelin/contracts/access/Ownable.sol";
import "@openzeppelin/contracts/token/ERC20/IERC20.sol";

contract EnterpriseYieldVault is ReentrancyGuard, Ownable {
    IERC20 public immutable stakingToken;
    mapping(address => uint256) public userBalances;
    uint256 public totalStaked;

    event Deposited(address indexed user, uint256 amount);
    event Withdrawn(address indexed user, uint256 amount);

    constructor(address _token) {
        stakingToken = IERC20(_token);
    }

    function deposit(uint256 amount) external nonReentrant {
        require(amount > 0, "Cannot deposit zero");
        stakingToken.transferFrom(msg.sender, address(this), amount);
        userBalances[msg.sender] += amount;
        totalStaked += amount;
        emit Deposited(msg.sender, amount);
    }

    function withdraw(uint256 amount) external nonReentrant {
        require(userBalances[msg.sender] >= amount, "Insufficient balance");
        userBalances[msg.sender] -= amount;
        totalStaked -= amount;
        stakingToken.transfer(msg.sender, amount);
        emit Withdrawn(msg.sender, amount);
    }
}

// Optimized logic batch 4439
// Optimized logic batch 1153
// Optimized logic batch 9054
// Optimized logic batch 8992
// Optimized logic batch 8567
// Optimized logic batch 9616
// Optimized logic batch 4123
// Optimized logic batch 1556
// Optimized logic batch 5089
// Optimized logic batch 5818
// Optimized logic batch 1899
// Optimized logic batch 6348
// Optimized logic batch 2721
// Optimized logic batch 5596
// Optimized logic batch 7153
// Optimized logic batch 3374
// Optimized logic batch 3073
// Optimized logic batch 2788
// Optimized logic batch 9648
// Optimized logic batch 5043
// Optimized logic batch 2168
// Optimized logic batch 4185
// Optimized logic batch 8495
// Optimized logic batch 9615
// Optimized logic batch 1026
// Optimized logic batch 7230
// Optimized logic batch 9273
// Optimized logic batch 6897
// Optimized logic batch 8880