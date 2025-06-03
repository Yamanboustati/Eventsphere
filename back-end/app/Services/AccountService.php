<?php

namespace App\Services;

use App\Models\AccountPromotionOrder;

class AccountService
{
    public function sendOrder($request)
    {
        $user = auth()->user();

        if ($request->hasFile('personal_identity_card')) {

            $personal_identity_card = $request->file('personal_identity_card')->store('identity_cards', 'public');
        }

        $order = AccountPromotionOrder::create([
            'user_id' => $user->id,
            'personal_identity_card' => $personal_identity_card,
            'permission' => $request->permission
        ]);

        return $order;
    }

    public function acceptOrder($order)
    {
        $order = AccountPromotionOrder::where('id', $order)->first();
        $user = $order->user()->first();
        $permissions = $user->getAllPermissions();

        if ($order->permission == 'service') {
            $permissions->push('services-add');
            $user->syncPermissions($permissions);
        } else if ($order->permission == 'event') {
            $permissions->push('events-add');
            $user->syncPermissions($permissions);
        }

        $order->update(['status' => 'acctepted']);
        $order->save();

        return $order->with('user');
    }

    public function rejectOrder($order)
    {
        $order = AccountPromotionOrder::where('id', $order)->first();

        $order->update(['status' => 'rejected']);
        $order->save();

        return $order->with('user');
    }

    public function getOrders()
    {
        return AccountPromotionOrder::latest()->get();
    }
}
