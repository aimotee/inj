// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.13;

import {IExchangeModule} from "../lib/solidity-contracts/src/Exchange.sol";

contract SpotMarket {
    IExchangeModule private _exchange;

    constructor(address exchangeAddress) {
        _exchange = IExchangeModule(payable(exchangeAddress));
    }

    function createOrder(string memory subaccountId, IExchangeModule.SpotOrder calldata order) public {
        IExchangeModule.BatchUpdateOrdersRequest memory request;
        request.spotOrdersToCreate = new IExchangeModule.SpotOrder[](1);
        request.spotOrdersToCreate[0] = order;
        request.subaccountID = subaccountId;

        _exchange.batchUpdateOrders(msg.sender, request);
    }

    function cancelOrder(string memory subaccountId, IExchangeModule.OrderData calldata orderData) public {
        IExchangeModule.BatchUpdateOrdersRequest memory request;
        request.spotOrdersToCancel = new IExchangeModule.OrderData[](1);
        request.spotOrdersToCancel[0] = orderData;
        request.subaccountID = subaccountId;

        _exchange.batchUpdateOrders(msg.sender, request);
    }
}