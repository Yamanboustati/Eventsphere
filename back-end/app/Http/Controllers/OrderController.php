<?php

namespace App\Http\Controllers;

use RuntimeException;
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
            'message' => 'Order created successfully',
            'order'   => $order,
        ], 201);
    }

    public function update(UpdateOrderRequset $request, $id)
    {
        $order = $this->orderService->updateOrder($id, $request->validated());

        return response()->json([
            'message' => 'Order updated successfully',
            'order'   => $order,
        ]);
    }

    public function destroy($id)
    {
        $this->orderService->deleteOrder($id);
        return response()->json(['message' => 'Order deleted successfully']);
    }

    public function acceptOrder($id)
    {
        try {
            $order = $this->orderService->acceptOrder($id);
        } catch (RuntimeException $e) {
            return response()->json(['error' => $e->getMessage()], 400);
        }

        return response()->json(['message' => 'Order accepted and paid successfully']);
    }

    public function rejectOrder($id)
    {
        try {
            $order = $this->orderService->rejectOrder($id);
        } catch (RuntimeException $e) {
            return response()->json(['error' => $e->getMessage()], 400);
        }

        return response()->json(['message' => 'Order rejected successfully']);
    }

public function indexProviderOrder()
{
    $status = request()->query('status'); 

    $orders = $this->orderService->listProviderOrders(Auth::id(), $status);

    return response()->json(['orders' => $orders]);
}

    public function indexOwnerOrder()
    {
        $orders = $this->orderService->listOwnerOrders(Auth::id());
        return response()->json(['orders' => $orders]);
    }
}
