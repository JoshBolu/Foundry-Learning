// SPDX-License-Identifier:MIT
pragma solidity 0.8.18;

import { Script } from "forge-std/Script.sol";
import { SimpleStorage } from "../src/SimpleStorage.sol";

contract DeploySimpleStorage is Script {
    function run() external returns(SimpleStorage){
        
        // any transaction after startBroadcast will be sent to the network
        vm.startBroadcast();
        SimpleStorage simpleStorage = new SimpleStorage();
        vm.stopBroadcast();
        // any transaction after stopBroadcast will not be sent to the network
        return simpleStorage;        
    }
}
