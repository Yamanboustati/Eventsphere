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
                'message' => 'Order sent successfully, we will contact with you.',
                'data' => $order
            ]);
        } catch (Exception $e) {
            return response()->json([
                'error' => 'Error sending order: ' . $e->getMessage()
            ], 500);
        }
    }

    public function acceptAccountPromotionOrder($order)
    {
        try {

            $order = $this->accountService->acceptOrder($order);
            return response()->json([
                'message' => 'Order accepted successfully.',
                'data' => $order
            ]);
        } catch (Exception $e) {
            return response()->json([
                'error' => 'Error : ' . $e->getMessage()
            ], 500);
        }
    }

    public function rejectAccountPromotionOrder($order)
    {
        try {

            $order = $this->accountService->rejectOrder($order);
            return response()->json([
                'message' => 'Order rejected successfully.',
                'data' => $order
            ]);
        } catch (Exception $e) {
            return response()->json([
                'error' => 'Error : ' . $e->getMessage()
            ], 500);
        }
    }

    public function getAccountPromotionOrders()
    {
        try {

            $orders = $this->accountService->getOrders();
            return response()->json([
                'message' => 'Success.',
                'data' => $orders
            ]);
        } catch (Exception $e) {
            return response()->json([
                'error' => 'Error : ' . $e->getMessage()
            ], 500);
        }
    }
}
