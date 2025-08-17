<?php
namespace App\Http\Controllers;

use App\Models\Notification;
use Illuminate\Http\Request;

class NotificationController extends Controller
{
    public function index(Request $request)
    {
        $user = $request->user();

        
        $lang = $request->header('Accept-Language') ?? 'en';

       
        $notifications = $user->notifications()->get()->map(function ($notification) use ($lang) {
            return [
                'id' => $notification->id,
                'title' => $lang === 'ar' ? $notification->title_ar : $notification->title_en,
                'message' => $lang === 'ar' ? $notification->message_ar : $notification->message_en,
                'seen' => $notification->seen,
                'created_at' => $notification->created_at,
            ];
        });

       
        $user->notifications()->where('seen', false)->update(['seen' => true]);

        return response()->json([
            'notifications' => $notifications
        ]);
    }
}
