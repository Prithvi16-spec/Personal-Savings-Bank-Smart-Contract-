// SPDX-License-Identifier: MIT

pragma solidity ^0.8.30;

contract PrivateDigitalVault{
    //State variable to store the address of the owner
    address public owner;

    //Constructor for the contract
    constructor(){
        owner = msg.sender;
    }

    //modifier for functions which require only the person who deployed the contract
    modifier onlyOwner(){
        require(msg.sender==owner,"Access denied: Only owner can access this function.");
        _; //signifies that this modifier will be used in functions
    }

    //Event to log deposits and withdrawals
    event Deposit(address indexed sender, uint256 amount);
    event Withdraw(address indexed owner, uint256 amount);

    //1.deposit() : Allows any user to send ETH to the contract
    function deposit() public payable{
        require(msg.value>0,"Deposit amount must be greater than 0.");
        emit Deposit(msg.sender,msg.value);
    }

    //2.getBalance() function : Returns the current ETH Balance of the contract.
    function getBalance() public onlyOwner view returns (uint256){
        return address(this).balance;
    }

    //3.withdraw(uint _amount) function: Allows only the owner to withdraw a specific amount.
    function withdraw(uint _amount) public payable onlyOwner{
        //To check whether the owner could withdraw ETH as requested.
        require(address(this).balance>=_amount,"Insufficient ETH balance in the vault.");

        //withdrawing the requested amount of money from the contract using ".call" method
        (bool status, ) = owner.call{value: _amount}("");
        require(status, "Transfer failed!");

        emit Withdraw(msg.sender, _amount);
    }
}