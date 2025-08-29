<?php

namespace App\Http\Controllers;

use RuntimeException;
use App\Http\Requests\StoreOrderRequest;
use App\Http\Requests\UpdateOrderRequset;
use App\Models\Notification;
use App\Services\FcmService;
use App\Services\OrderService;
use Illuminate\Support\Facades\Auth;

class OrderController extends Controller
{
    protected $orderService;

    public function __construct(OrderService $orderService)
    {
        $this->orderService = $orderService;
    }

public function store(StoreOrderRequest $request, FcmService $fcm)
{
  
    $order = $this->orderService->createOrder(Auth::id(), $request->validated());

    $user = Auth::user();
    $lang = $request->header('Accept-Language') ?? 'en';

    $title_en = 'Order Created!';
    $message_en = 'Your order has been created successfully.';
    $title_ar = 'تم إنشاء الطلب!';
    $message_ar = 'تم إنشاء طلبك بنجاح.';

    Notification::create([
        'user_id' => $user->id,
        'title_en' => $title_en,
        'title_ar' => $title_ar,
        'message_en' => $message_en,
        'message_ar' => $message_ar,
        'seen' => false,
    ]);

    if ($user->device) {
        $fcm->sendToToken(
            $user->device->token,
            $lang === 'ar' ? $title_ar : $title_en,
            $lang === 'ar' ? $message_ar : $message_en
        );
    }

    
    return response()->json([
        'message' => __('messages.order_created_successfully'),
        'order' => $order,
    ], 201);
}


    public function update(UpdateOrderRequset $request, $id)
    {
        $order = $this->orderService->updateOrder($id, $request->validated());

        return response()->json([
             'message' => __('messages.order_updated_successfully'),
            'order'   => $order,
        ]);
    }

    public function destroy($id)
    {
        $this->orderService->deleteOrder($id);
        return response()->json(['message' => __('messages.order_deleted_successfully')]);
    }
public function acceptOrder($id, FcmService $fcm)
{
    try {
        
        $order = $this->orderService->acceptOrder($id);
    } catch (\RuntimeException $e) {
        return response()->json([
            'message' => __('messages.order_accept_failed'),
            'error' => $e->getMessage()
        ], 400);
    }

    
    $user = $order->user; 
    if ($user) {
        $lang = request()->header('Accept-Language') ?? 'en';

        $title_en = 'Order Accepted!';
        $message_en = 'Your order has been accepted.';
        $title_ar = 'تم قبول الطلب!';
        $message_ar = 'تم قبول طلبك.';

        Notification::create([
            'user_id' => $user->id,
            'title_en' => $title_en,
            'title_ar' => $title_ar,
            'message_en' => $message_en,
            'message_ar' => $message_ar,
            'seen' => false,
        ]);

        if ($user->device) {
            $fcm->sendToToken(
                $user->device->token,
                $lang === 'ar' ? $title_ar : $title_en,
                $lang === 'ar' ? $message_ar : $message_en
            );
        }
    }

    
    return response()->json(['message' => __('messages.order_accepted_paid_successfully')]);
}


    public function rejectOrder($id)
    {
        try {
            $order = $this->orderService->rejectOrder($id);
        } catch (\RuntimeException $e) {
            return response()->json([  'message' => __('messages.order_reject_failed'),
            'error' => $e->getMessage()], 400);
        }

        return response()->json(['message' => __('messages.order_rejected_successfully')]);
    }

public function indexProviderOrder()
{
    $status = request()->query('status'); 
      $serviceId = request()->query('service_id');

    $orders = $this->orderService->listProviderOrders(Auth::id(), $serviceId,$status);

    return response()->json(['message' => __('messages.provider_orders_listed'),
    'orders' => $orders]);
}

  public function indexOwnerOrder()
{
    $eventId = request()->query('event_id');
    $status = request()->query('status');

    $orders = $this->orderService->listOwnerOrdersByEvent(Auth::id(), $eventId, $status);

    return response()->json([
        'message' => __('messages.owner_orders_listed'),
        'orders' => $orders
    ]);
}

}
