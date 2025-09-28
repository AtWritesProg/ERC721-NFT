// SPDX-License-Identifier: MIT
pragma solidity ^0.8.18;

import {Script} from "forge-std/Script.sol";
import {BasicNFT} from "../src/BasicNFT.sol";

contract MintBasicNFT is Script {
    string public constant DOG = "ipfs://QmSZpFX81T9ddjQvaPNhjjhwkKQN5HMJ15EdzdHqBDa2Qb";

    function run() external {
        uint256 deployerPrivateKey = vm.envUint("PRIVATE_KEY");
        address nftAddress = vm.envAddress("BASIC_NFT_ADDRESS");

        vm.startBroadcast(deployerPrivateKey);

        BasicNFT(nftAddress).mintNft(DOG);

        vm.stopBroadcast();
    }
}
