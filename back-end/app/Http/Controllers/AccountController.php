<?php

namespace App\Http\Controllers;

use Exception;
use App\Http\Requests\AcountPromotionRequest;
use App\Services\AccountService;
use Illuminate\Http\Request;

class AccountController extends Controller
{
    private $acountService;

    public function __construct(AccountService $accountService)
    {
        $this->accountService = $accountService;
    }
    public function sendAccountPromotionOrder(AcountPromotionRequest $request)
    {
        try {

            $order = $this->accountService->sendOrder($request);
           return response()->json([
             'message' => __('messages.order_sent_successfully'),
             'data' => $order
             ]);
        } catch (\Exception $e) {
            return response()->json([
               'error' => __('messages.error_sending_order', ['error' => $e->getMessage()])
                ], 500);
        }
    }

    public function acceptAccountPromotionOrder($order)
    {
        try {

            $order = $this->accountService->acceptOrder($order);
            return response()->json([
              'message' => __('messages.order_accepted_successfully'),
                'data' => $order
            ]);
        } catch (Exception $e) {
            return response()->json([
              'error' => __('messages.error_accepting_order', ['error' => $e->getMessage()])
            ], 500);
        }
    }

    public function rejectAccountPromotionOrder($order)
    {
        try {

            $order = $this->accountService->rejectOrder($order);
            return response()->json([
               'message' => __('messages.order_rejected_successfully'),
                'data' => $order
            ]);
        } catch (Exception $e) {
            return response()->json([
             'error' => __('messages.error_rejecting_order', ['error' => $e->getMessage()])
            ], 500);
        }
    }

    public function getAccountPromotionOrders()
    {
        try {

            $orders = $this->accountService->getOrders();
            return response()->json([
               'message' => __('messages.orders_retrieved_successfully'),
                'data' => $orders
            ]);
        } catch (Exception $e) {
            return response()->json([
               'error' => __('messages.error_retrieving_orders', ['error' => $e->getMessage()])
            ], 500);
        }
    }
}
