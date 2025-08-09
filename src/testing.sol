// SPDX-License-Identifier: MIT
pragma solidity ^0.8.18;

error cantdivide();

contract div{
    function division(uint a, uint b) public pure returns(uint){
        uint c = a/b;
        if(b==0){
            revert cantdivide();
        }
        return c;
    }
}