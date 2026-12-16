// SPDX-License-Identifier: MIT
pragma solidity 0.8.28;

/// @notice Pure reference calculation; never holds or transfers funds.
/// @dev Caller must validate intents and order requests before calling.
contract AllocationModel {
    error LengthMismatch();
    error TooManyRequests();

    function allocate(
        uint256 capacity,
        uint256[] calldata requests,
        bool[] calldata allowPartial
    ) external pure returns (uint256[] memory allocations, uint256 remaining) {
        uint256 n = requests.length;
        if (n != allowPartial.length) revert LengthMismatch();
        if (n > 1000) revert TooManyRequests();
        allocations = new uint256[](n);
        remaining = capacity;
        for (uint256 i = 0; i < n; ++i) {
            uint256 amount = requests[i];
            uint256 allocated = amount <= remaining ? amount : (allowPartial[i] ? remaining : 0);
            allocations[i] = allocated;
            remaining -= allocated;
        }
    }
}
