<?php

namespace App\Services;

use App\Models\User;

class WalletService
{
    public function getWalletBalanceAndPoints(User $user)
    {
        $wallet = $user->wallet;

        return [
            'balance' => $wallet->balance ?? 0,
            'loyalty_points' => $wallet->loyalty_points ?? 0,
        ];
    }
}
