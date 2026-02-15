// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

import {DeployBasicNft} from "../script/DeployBasicNft.s.sol";
import {BasicNft} from "../src/BasicNft.sol";
import {Test, console2} from "forge-std/Test.sol";
import {MintBasicNft} from "../script/Interactions.s.sol";
import {ZkSyncChainChecker} from "lib/foundry-devops/src/ZkSyncChainChecker.sol";

contract BasicNftTest is Test, ZkSyncChainChecker {
    string constant NFT_NAME = "Dogie";
    string constant NFT_SYMBOL = "DOG";
    BasicNft public basicNft;
    DeployBasicNft public deployer;
    address public deployerAddress;

    string public constant PUG_URI =
        "ipfs://bafybeig37ioir76s7mg5oobetncojcm3c3hxasyd4rvid4jqhy4gkaheg4/?filename=0-PUG.json";
    address public constant USER = address(1);

    function setUp() public {
        if (!isZkSyncChain()) {
            deployer = new DeployBasicNft();
            basicNft = deployer.run();
        } else {
            basicNft = new BasicNft();
        }
    }

    function testInitializedCorrectly() public view {
        assert(keccak256(abi.encodePacked(basicNft.name())) == keccak256(abi.encodePacked((NFT_NAME))));
        assert(keccak256(abi.encodePacked(basicNft.symbol())) == keccak256(abi.encodePacked((NFT_SYMBOL))));
    }

    function testCanMintAndHaveABalance() public {
        vm.prank(USER);
        basicNft.mintNft(PUG_URI);

        assert(basicNft.balanceOf(USER) == 1);
    }

    function testTokenURIIsCorrect() public {
        vm.prank(USER);
        basicNft.mintNft(PUG_URI);

        assert(keccak256(abi.encodePacked(basicNft.tokenURI(0))) == keccak256(abi.encodePacked(PUG_URI)));
    }

    function testMintIncreasesTokenCounter() public {
        uint256 counterBefore = basicNft.getTokenCounter();

        vm.prank(USER);
        basicNft.mintNft(PUG_URI);

        assertEq(basicNft.getTokenCounter(), counterBefore + 1);
    }

    function testOwnerOfMintedToken() public {
        vm.prank(USER);
        basicNft.mintNft(PUG_URI);

        assertEq(basicNft.ownerOf(0), USER);
    }

    function testTokenUriNotEmpty() public {
        vm.prank(USER);
        basicNft.mintNft(PUG_URI);

        string memory uri = basicNft.tokenURI(0);
        assert(bytes(uri).length > 0);
    }
}
