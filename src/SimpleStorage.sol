// SPDX-License-Identifier: MIT
pragma solidity 0.8.18; // saying it must use only this verion

// pragma solidity ^0.8.18; // means we are okay with any newer version
// pragma solidity >=0.8.18 < 0.9.0; //means we could use any compiler between theses values
// Every code must end with ';'

contract SimpleStorage {
    uint256 public favoriteNumber;

    People[] public people;
    mapping(string => uint256) public nameToFavouriteNumber;

    struct 
    People {
        uint256 favoriteNumber;
        string name;
    }

    function store(uint256 _num) public virtual {
        favoriteNumber = _num;
    }

    function retrieve() public view returns (uint256) {
        return favoriteNumber;
    }

    function addPeople(uint256 _favouriteNumber, string memory _name) public {
        // People memory newPeople = People({
        //     favoriteNumber: _favouriteNumber,
        //     name: _name
        // });
        // people.push(newPeople);
        people.push(People(_favouriteNumber, _name));
        // mapping testing
        // nameTOFavouriteNumber[_name].push(_favouriteNumber);
        nameToFavouriteNumber[_name] = _favouriteNumber;
    }
}
