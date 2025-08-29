<?php

namespace App\Http\Controllers;

use App\Services\WalletService;
use Illuminate\Http\Request;

class WalletController extends Controller
{
    protected $walletService;

    public function __construct(WalletService $walletService)
    {
        $this->walletService = $walletService;
    }

    public function showWallet(Request $request)
    {
        try {
            $user = $request->user();
            $walletData = $this->walletService->getWalletBalanceAndPoints($user);

            return response()->json([
                'message' => __('messages.wallet_fetched_successfully'),
                'wallet' => $walletData
            ], 200);
        } catch (\Exception $e) {
            return response()->json([
                'message' => __('messages.wallet_fetch_failed'),
                'error' => $e->getMessage()
            ], 500);
        }
    }
     public function convertPoints(Request $request)
    {
        try {
            $user = $request->user();
            $result = $this->walletService->convertPointsToBalance($user);

            if (!$result['success']) {
                return response()->json([
                    'message' => 'No loyalty points available for conversion.',
                    'wallet' => $result['wallet']
                ], 400);
            }

            return response()->json([
                'message' => 'Loyalty points converted to balance successfully.',
                'wallet' => $result['wallet']
            ], 200);
        } catch (\Exception $e) {
            return response()->json([
                'message' => 'Failed to convert points to balance.',
                'error' => $e->getMessage()
            ], 500);
        }
    }
}
