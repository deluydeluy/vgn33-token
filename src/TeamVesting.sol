// SPDX-License-Identifier: MIT
pragma solidity ^0.8.27;

import {VestingWallet} from "@openzeppelin/contracts/finance/VestingWallet.sol";
import {VestingWalletCliff} from "@openzeppelin/contracts/finance/VestingWalletCliff.sol";

/// @title Verrouillage de la part équipe (10 % de la supply)
/// @notice Portefeuille de vesting OpenZeppelin : rien n'est libéré avant la falaise (cliff),
///         puis la libération est linéaire jusqu'à la fin de la durée.
/// @dev La supply reste entièrement minée sur le portefeuille du déployeur. Ensuite, on
///      transfère 15 000 000 jetons vers ce contrat. La durée (1 ou 2 ans) et le cliff
///      doivent être confirmés avant tout usage réel. Ce contrat n'est pas déployé ici.
contract TeamVesting is VestingWalletCliff {
    constructor(address beneficiary, uint64 startTimestamp, uint64 durationSeconds, uint64 cliffSeconds)
        VestingWallet(beneficiary, startTimestamp, durationSeconds)
        VestingWalletCliff(cliffSeconds)
    {}
}
