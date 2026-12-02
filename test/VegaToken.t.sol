// SPDX-License-Identifier: MIT
pragma solidity ^0.8.27;

import {Test} from "forge-std/Test.sol";
import {VegaToken} from "../src/VegaToken.sol";
import {TeamVesting} from "../src/TeamVesting.sol";

contract VegaTokenTest is Test {
    VegaToken internal token;

    address internal constant RECIPIENT = 0xF36d6a96392706B71267e46325853988AddDC4ca;
    uint256 internal constant SUPPLY = 150_000_000 * 10 ** 18;
    uint256 internal constant TEAM_SHARE = 15_000_000 * 10 ** 18;
    uint256 internal constant RESERVE_SHARE = 90_000_000 * 10 ** 18;
    uint256 internal constant INVESTOR_SHARE = 30_000_000 * 10 ** 18;
    uint256 internal constant BONUS_SHARE = 15_000_000 * 10 ** 18;

    address internal alice = makeAddr("alice");
    address internal bob = makeAddr("bob");
    address internal teamMember = makeAddr("team");

    function setUp() public {
        token = new VegaToken(RECIPIENT);
    }

    function test_supplyMintedToRecipient() public view {
        assertEq(token.totalSupply(), SUPPLY);
        assertEq(token.balanceOf(RECIPIENT), SUPPLY);
        assertEq(token.decimals(), 18);
        assertEq(token.name(), "Vega Nikola 33");
        assertEq(token.symbol(), "VGN33");
    }

    function test_allocationAddsUpToSupply() public pure {
        assertEq(RESERVE_SHARE + INVESTOR_SHARE + TEAM_SHARE + BONUS_SHARE, SUPPLY);
        assertEq(RESERVE_SHARE, (SUPPLY * 60) / 100);
        assertEq(INVESTOR_SHARE, (SUPPLY * 20) / 100);
        assertEq(TEAM_SHARE, (SUPPLY * 10) / 100);
        assertEq(BONUS_SHARE, (SUPPLY * 10) / 100);
    }

    function test_revertOnZeroRecipient() public {
        vm.expectRevert(VegaToken.ZeroRecipient.selector);
        new VegaToken(address(0));
    }

    function test_transfer() public {
        vm.prank(RECIPIENT);
        bool ok = token.transfer(alice, 1_000 * 10 ** 18);
        assertTrue(ok);
        assertEq(token.balanceOf(alice), 1_000 * 10 ** 18);
        assertEq(token.balanceOf(RECIPIENT), SUPPLY - 1_000 * 10 ** 18);
        assertEq(token.totalSupply(), SUPPLY);
    }

    function test_approveAndTransferFrom() public {
        uint256 amount = 5_000 * 10 ** 18;
        vm.prank(RECIPIENT);
        token.approve(alice, amount);
        assertEq(token.allowance(RECIPIENT, alice), amount);

        vm.prank(alice);
        bool ok = token.transferFrom(RECIPIENT, bob, amount);
        assertTrue(ok);
        assertEq(token.balanceOf(bob), amount);
        assertEq(token.allowance(RECIPIENT, alice), 0);
        assertEq(token.balanceOf(RECIPIENT), SUPPLY - amount);
    }

    function test_burnReducesSupplyAndBalance() public {
        uint256 amount = 2_000 * 10 ** 18;
        vm.prank(RECIPIENT);
        token.burn(amount);
        assertEq(token.totalSupply(), SUPPLY - amount);
        assertEq(token.balanceOf(RECIPIENT), SUPPLY - amount);
    }

    function test_noMintAfterDeploy() public {
        (bool success,) = address(token).call(abi.encodeWithSignature("mint(address,uint256)", alice, 1));
        assertFalse(success);
        assertEq(token.totalSupply(), SUPPLY);
        assertEq(token.balanceOf(RECIPIENT), SUPPLY);
    }

    function test_teamVestingCliffThenRelease() public {
        uint64 start = uint64(vm.getBlockTimestamp() + 1 days);
        uint64 duration = 730 days; // 2 ans au total
        uint64 cliff = 365 days; // 1 an de verrouillage avant première libération

        TeamVesting vesting = new TeamVesting(teamMember, start, duration, cliff);

        vm.prank(RECIPIENT);
        token.transfer(address(vesting), TEAM_SHARE);
        assertEq(token.balanceOf(address(vesting)), TEAM_SHARE);
        assertEq(token.balanceOf(RECIPIENT), SUPPLY - TEAM_SHARE);

        // Avant le début : rien n'est libérable
        assertEq(vesting.vestedAmount(address(token), uint64(block.timestamp)), 0);

        // Juste avant la fin du cliff : toujours 0
        vm.warp(start + cliff - 1);
        assertEq(vesting.releasable(address(token)), 0);

        // Au moment du cliff, le calendrier linéaire s'applique d'un coup
        // (365 / 730 = 50 % de la part équipe).
        vm.warp(start + cliff);
        uint256 atCliff = (TEAM_SHARE * uint256(cliff)) / duration;
        assertEq(vesting.releasable(address(token)), atCliff);

        vm.prank(teamMember);
        vesting.release(address(token));
        assertEq(token.balanceOf(teamMember), atCliff);
        assertEq(token.balanceOf(address(vesting)), TEAM_SHARE - atCliff);

        // Plus tard dans la durée (548 / 730 de la supply équipe)
        vm.warp(start + 548 days);
        uint256 atLater = (TEAM_SHARE * 548 days) / duration;
        assertEq(vesting.releasable(address(token)), atLater - atCliff);
        vesting.release(address(token));
        assertEq(token.balanceOf(teamMember), atLater);

        // Après la durée complète : le reste est libérable
        vm.warp(start + duration);
        assertEq(vesting.releasable(address(token)), TEAM_SHARE - atLater);
        vesting.release(address(token));
        assertEq(token.balanceOf(teamMember), TEAM_SHARE);
        assertEq(token.balanceOf(address(vesting)), 0);
    }

    function test_teamVestingCliffRejectsCliffLongerThanDuration() public {
        uint64 start = uint64(block.timestamp);
        vm.expectRevert();
        new TeamVesting(teamMember, start, 365 days, 366 days);
    }
}
