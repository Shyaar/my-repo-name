// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.30;

import { IERC20 } from "@openzeppelin/contracts/token/ERC20/IERC20.sol";

contract SavingsVault {
    //map user => token => balance
    mapping(address => mapping(address => uint256)) public balanceOf;

    
    function deposit(
        address _user,
        address _tokenAddress,
        uint256 _amount
    ) public {
        if (
            _amount == 0 || _user == address(0) || _tokenAddress == address(0)
        ) {
            revert();
        }
        balanceOf[_user][_tokenAddress] += _amount;
    }

    function withdraw(
        address _user,
        address _tokenAddress,
        uint256 _amount
    ) public {
        if (
            _amount == 0 || _user == address(0) || _tokenAddress == address(0)
        ) {
            revert();
        }

        if (balanceOf[_user][_tokenAddress] < _amount) {
            revert();
        }
        bool success = IERC20(_tokenAddress).transfer(_user, _amount);

        require(success, "Transfer failed");
        balanceOf[_user][_tokenAddress] -= _amount;
    }
}
