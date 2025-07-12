<?php

namespace App\Http\Controllers;

use App\Http\Requests\StoreOrderRequest;
use App\Http\Requests\UpdateOrderRequset;
use App\Services\OrderService;
use Illuminate\Support\Facades\Auth;

class OrderController extends Controller
{
    protected $orderService;

    public function __construct(OrderService $orderService)
    {
        $this->orderService = $orderService;
    }

    public function store(StoreOrderRequest $request)
    {
        $order = $this->orderService->createOrder(Auth::id(), $request->validated());

        return response()->json([
              'message' => __('messages.order_created_successfully'),
            'order'   => $order,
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

    public function acceptOrder($id)
    {
        try {
            $order = $this->orderService->acceptOrder($id);
        } catch (\RuntimeException $e) {
            return response()->json([  'message' => __('messages.order_accept_failed'),
            'error' => $e->getMessage()], 400);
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
    {    $status = request()->query('status'); 
        $orders = $this->orderService->listOwnerOrders(Auth::id(),$status);
        return response()->json([  'message' => __('messages.owner_orders_listed'),
        'orders' => $orders]);
    }
}
