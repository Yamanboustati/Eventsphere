<?php

namespace App\Http\Controllers;

use App\Models\Device;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;

class DeviceController extends Controller
{
    public function register(Request $request)
    {
        $request->validate([
            'token' => 'required|string|unique:devices,token'
        ]);

        
        $userId = Auth::check() ? Auth::id() : null;

        Device::updateOrCreate(
            ['token' => $request->token],
            ['user_id' => $userId]
        );

        return response()->json(['message' => 'Device registered successfully']);
    }

   
    public function unregister(Request $request)
    {
        $request->validate([
            'token' => 'required|string'
        ]);

        Device::where('token', $request->token)->delete();

        return response()->json(['message' => 'Device unregistered successfully']);
    }
}
