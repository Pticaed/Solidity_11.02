// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract ProductStore {
    struct Product {
        string name;
        string description;
        address creator;
        uint256 timestamp;
        string imageUrl;
    }

    Product[] public products;

    function addProduct(string memory _name, string memory _description, string memory _imageUrl) public {
        products.push(Product({
            name: _name,
            description: _description,
            creator: msg.sender,
            timestamp: block.timestamp,
            imageUrl: _imageUrl
        }));
    }

    function getAllProducts() public view returns (Product[] memory) {
        return products;
    }
}