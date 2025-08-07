// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.13;

import "forge-std/Test.sol";
import "../src/SpotMarket.sol";
import {IExchangeModule} from "../lib/solidity-contracts/src/Exchange.sol";
import {ExchangeTypes} from "../lib/solidity-contracts/src/ExchangeTypes.sol";


contract MockExchange is IExchangeModule {
    function approve(address, Authorization[] calldata) external returns (bool) { return true; }
    function revoke(address, ExchangeTypes.MsgType[] calldata) external returns (bool) { return true; }
    function allowance(address, address, ExchangeTypes.MsgType) external view returns (bool) { return true; }
    function subaccountDeposit(string calldata, string calldata) external view returns (uint256, uint256) { return (0, 0); }
    function subaccountDeposits(string calldata, string calldata, uint32) external view returns (SubaccountDepositData[] memory) { SubaccountDepositData[] memory a; return a; }
    function subaccountPositions(string calldata) external view returns (DerivativePosition[] memory) { DerivativePosition[] memory a; return a; }
    function deposit(address, string calldata, string calldata, uint256) external returns (bool) { return true; }
    function withdraw(address, string calldata, string calldata, uint256) external returns (bool) { return true; }
    function subaccountTransfer(address, string calldata, string calldata, string calldata, uint256) external returns (bool) { return true; }
    function externalTransfer(address, string calldata, string calldata, string calldata, uint256) external returns (bool) { return true; }
    function batchUpdateOrders(address, BatchUpdateOrdersRequest calldata) external returns (BatchUpdateOrdersResponse memory) { BatchUpdateOrdersResponse memory a; return a; }
    function derivativeOrdersByHashes(DerivativeOrdersRequest calldata) external returns (TrimmedDerivativeLimitOrder[] memory) { TrimmedDerivativeLimitOrder[] memory a; return a; }
    function createDerivativeLimitOrder(address, DerivativeOrder calldata) external returns (CreateDerivativeLimitOrderResponse memory) { CreateDerivativeLimitOrderResponse memory a; return a; }
    function batchCreateDerivativeLimitOrders(address, DerivativeOrder[] calldata) external returns (BatchCreateDerivativeLimitOrdersResponse memory) { BatchCreateDerivativeLimitOrdersResponse memory a; return a; }
    function createDerivativeMarketOrder(address, DerivativeOrder calldata) external returns (CreateDerivativeMarketOrderResponse memory) { CreateDerivativeMarketOrderResponse memory a; return a; }
    function cancelDerivativeOrder(address, string calldata, string calldata, string calldata, int32, string calldata) external returns (bool) { return true; }
    function batchCancelDerivativeOrders(address, OrderData[] calldata) external returns (bool[] memory) { bool[] memory a; return a; }
    function increasePositionMargin(address, string calldata, string calldata, string calldata, uint256) external returns (bool) { return true; }
    function decreasePositionMargin(address, string calldata, string calldata, string calldata, uint256) external returns (bool) { return true; }
    function spotOrdersByHashes(SpotOrdersRequest calldata) external returns (TrimmedSpotLimitOrder[] memory) { TrimmedSpotLimitOrder[] memory a; return a; }
    function createSpotLimitOrder(address, SpotOrder calldata) external returns (CreateSpotLimitOrderResponse memory) { CreateSpotLimitOrderResponse memory a; return a; }
    function batchCreateSpotLimitOrders(address, SpotOrder[] calldata) external returns (BatchCreateSpotLimitOrdersResponse memory) { BatchCreateSpotLimitOrdersResponse memory a; return a; }
    function createSpotMarketOrder(address, SpotOrder calldata) external returns (CreateSpotMarketOrderResponse memory) { CreateSpotMarketOrderResponse memory a; return a; }
    function cancelSpotOrder(address, string calldata, string calldata, string calldata, string calldata) external returns (bool) { return true; }
    function batchCancelSpotOrders(address, OrderData[] calldata) external returns (bool[] memory) { bool[] memory a; return a; }
}

contract SpotMarketTest is Test {
    SpotMarket spotMarket;
    MockExchange mockExchange;
    address user = address(0x2);
    string subaccountId = "0x1234567890123456789012345678901234567890123456789012345678901234";
    string marketId = "0x5678901234567890123456789012345678901234567890123456789012345678";

    function setUp() public {
        mockExchange = new MockExchange();
        spotMarket = new SpotMarket(address(mockExchange));
    }

    function testCreateOrder() public {
        vm.startPrank(user);
        IExchangeModule.SpotOrder memory order = IExchangeModule.SpotOrder({
            marketID: marketId,
            subaccountID: subaccountId,
            feeRecipient: "",
            price: 100e6,
            quantity: 1e18,
            cid: "",
            orderType: "buy",
            triggerPrice: 0
        });

        // We can't easily test the interaction with the precompile, 
        // so we just check that the call doesn't revert.
        spotMarket.createOrder(subaccountId, order);
        vm.stopPrank();
    }

    function testCancelOrder() public {
        vm.startPrank(user);
        IExchangeModule.OrderData memory orderData = IExchangeModule.OrderData({
            marketID: marketId,
            subaccountID: subaccountId,
            orderHash: "",
            orderMask: 0,
            cid: ""
        });

        // We can't easily test the interaction with the precompile, 
        // so we just check that the call doesn't revert.
        spotMarket.cancelOrder(subaccountId, orderData);
        vm.stopPrank();
    }
}