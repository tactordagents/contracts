// SPDX-License-Identifier: MIT
pragma solidity 0.8.28;

import {AllocationModel} from "../src/AllocationModel.sol";

contract AllocationModelTest {
    AllocationModel private model = new AllocationModel();

    function testDefaultPlan() public view {
        uint256[] memory requests = new uint256[](4);
        requests[0] = 4000;
        requests[1] = 3500;
        requests[2] = 2000;
        requests[3] = 3000;
        bool[] memory partialFlags = new bool[](4);
        partialFlags[3] = true;
        (uint256[] memory allocations, uint256 remaining) = model.allocate(10000, requests, partialFlags);
        require(allocations[0] == 4000 && allocations[1] == 3500, "first two");
        require(allocations[2] == 2000 && allocations[3] == 500 && remaining == 0, "last two");
    }

    function testSkipWhenPartialDisallowed() public view {
        uint256[] memory requests = new uint256[](2);
        requests[0] = 2;
        requests[1] = 1;
        (uint256[] memory a, uint256 remaining) = model.allocate(1, requests, new bool[](2));
        require(a[0] == 0 && a[1] == 1 && remaining == 0, "skip");
    }

    function testFuzzConservation(uint128 capacity, uint128 first, uint128 second, bool partialFirst, bool partialSecond) public view {
        uint256[] memory requests = new uint256[](2);
        requests[0] = first;
        requests[1] = second;
        bool[] memory partialFlags = new bool[](2);
        partialFlags[0] = partialFirst;
        partialFlags[1] = partialSecond;
        (uint256[] memory a, uint256 remaining) = model.allocate(capacity, requests, partialFlags);
        require(a[0] <= first && a[1] <= second, "request bound");
        require(a[0] + a[1] + remaining == capacity, "conservation");
        require(partialFirst || a[0] == 0 || a[0] == first, "first partialFlags");
        require(partialSecond || a[1] == 0 || a[1] == second, "second partialFlags");
    }

    function testRejectLengthMismatch() public {
        try model.allocate(1, new uint256[](1), new bool[](0)) {
            revert("expected failure");
        } catch (bytes memory reason) {
            require(bytes4(reason) == AllocationModel.LengthMismatch.selector, "wrong error");
        }
    }
}
