// SPDX-License-Identifier: MIT
pragma solidity ^0.8.27;

import {ERC20} from "@openzeppelin/contracts/token/ERC20/ERC20.sol";
import {ERC20Burnable} from "@openzeppelin/contracts/token/ERC20/extensions/ERC20Burnable.sol";

/// @title Vega Nikola 33 (VGN33)
/// @notice Token du projet VEGA SPACE AI. Supply fixe de 150 000 000 jetons
///         (18 décimales), entièrement minée au déploiement.
///         Aucune émission supplémentaire ensuite. Les détenteurs peuvent brûler leurs propres jetons.
contract VegaToken is ERC20, ERC20Burnable {
    uint256 public constant INITIAL_SUPPLY = 150_000_000 * 10 ** 18;

    error ZeroRecipient();

    /// @param recipient Adresse qui reçoit toute la supply au déploiement
    constructor(address recipient) ERC20("Vega Nikola 33", "VGN33") {
        if (recipient == address(0)) {
            revert ZeroRecipient();
        }
        _mint(recipient, INITIAL_SUPPLY);
    }
}
