// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {Script} from "forge-std/Script.sol";
import {BoxV2} from "../src/BoxV2.sol";
import {BoxV1} from "../src/BoxV1.sol";
import {DevOpsTools} from "lib/foundry-devops/src/DevOpsTools.sol";

contract UpgradeBox is Script {
    function run() external returns (address) {
       address mostrecentlyDeployed = DevOpsTools.get_most_recent_deployment("ERC1967Proxy", block.chainid);

       vm.startBroadcast();
       BoxV2 newBox = new BoxV2();
       vm.stopBroadcast();
       address proxy = upgradeBox(mostrecentlyDeployed, address(newBox));
       return proxy;
    }

    function upgradeBox(address proxyAddr, address newBox) public returns (address) {
        vm.startBroadcast();
        BoxV1 proxy = BoxV1(proxyAddr);
        proxy.upgradeToAndCall(newBox, "");
        vm.stopBroadcast();
        return address(proxy);
    }
}