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
        $user = $request->user();
        $walletData = $this->walletService->getWalletBalanceAndPoints($user);

        return response()->json($walletData, 200);
    }
}
