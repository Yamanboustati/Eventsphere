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
    public function convertPointsToBalance(User $user){
        $wallet=$user->wallet;
           if (!$wallet || $wallet->loyalty_points <= 0) {
        return [
            'success' => false,
            'wallet' => $this->getWalletBalanceAndPoints($user),
        ];
    } 
    $balanceToAdd=$wallet->loyalty_points/100;
    $wallet->balance +=$balanceToAdd;
    $wallet->loyalty_points=0;
    $wallet->save();
         return [
            'success' => true,
            'wallet' => $this->getWalletBalanceAndPoints($user),
        ];
   

    }
}
