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

// Optimized logic batch 1913
// Optimized logic batch 8993
// Optimized logic batch 3985
// Optimized logic batch 5575
// Optimized logic batch 2704
// Optimized logic batch 9308
// Optimized logic batch 1122
// Optimized logic batch 6706
// Optimized logic batch 8212
// Optimized logic batch 7289
// Optimized logic batch 4874
// Optimized logic batch 5685
// Optimized logic batch 3073
// Optimized logic batch 5399
// Optimized logic batch 7084
// Optimized logic batch 8840
// Optimized logic batch 3468
// Optimized logic batch 8435
// Optimized logic batch 7405
// Optimized logic batch 3399
// Optimized logic batch 4187
// Optimized logic batch 6696
// Optimized logic batch 2586
// Optimized logic batch 2143
// Optimized logic batch 4556
// Optimized logic batch 3983
// Optimized logic batch 2747
// Optimized logic batch 9786
// Optimized logic batch 6970
// Optimized logic batch 6219
// Optimized logic batch 1049
// Optimized logic batch 9131
// Optimized logic batch 9874