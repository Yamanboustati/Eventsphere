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
}
