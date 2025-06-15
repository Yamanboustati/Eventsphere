<?php

namespace App\Http\Controllers;

use App\Models\Wallet;
use Illuminate\Http\Request;


class WalletController extends Controller
{
  public function showwallet(Request $request)
  {
    $user = $request->user();
    $wallet = $user->wallet;
    return response()->json(
      [
        'balance' => $wallet->balance,
        'loyalty_points' => $wallet->loyalty_points,

      ],
      200
    );
  }
}
