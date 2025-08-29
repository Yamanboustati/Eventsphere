<?php

namespace App\Services;

use App\Http\Controllers\PaymentController;
use App\Models\Event;
use App\Models\Order;
use App\Models\Product;
use App\Models\EventService;
use Illuminate\Support\Facades\Auth;
use Illuminate\Http\Request;
use RuntimeException;

class OrderService
{
    public function createOrder(int $ownerId, array $data): Order
    {
        $order = Order::create([
            'owner_id' => $ownerId,
            'service_id' => $data['service_id'],
            'cost' => 0,
            'status' => 'pending',
            'payment_status' => 'unpaid',
        ]);

        $totalCost = 0;
        foreach ($data['products'] as $item) {
            $product = Product::findOrFail($item['id']);
        $quantity = isset($item['quantity']) ? $item['quantity'] : 1;

              $cost = $product->price * $quantity ;
                 $totalCost += $cost;

$order->products()->create([
    'product_id' => $product->id,
    'quantity'   => $quantity,
    'price'      => $product->price,
]);
 
        }

        $order->update(['cost' => $totalCost]);

        EventService::create([
            'event_id'   => $data['event_id'],
            'service_id' => $data['service_id'],
            'order_id'   => $order->id,
        ]);

        return $order->load('products');
    }

    public function updateOrder(int $orderId, array $data): Order
    {
        $order = Order::with('products')->findOrFail($orderId);
        $existing = $order->products->keyBy('product_id');
        $totalCost = 0;

        foreach ($data['products'] as $item) {
            $product = Product::findOrFail($item['id']);
            $qty = isset($item['quantity']) ? $item['quantity'] : 1;

            $price = $product->price;

            if ($qty === 0) {
                $existing->has($item['id']) && $existing[$item['id']]->delete();
                continue;
            }

            $totalCost += $price * $qty;

            if ($existing->has($item['id'])) {
                $existing[$item['id']]->update([
                    'quantity' => $qty,
                    'price'    => $price,
                ]);
            } else {
                $order->products()->create([
                    'product_id' => $product->id,
                    'quantity'   => $qty,
                    'price'      => $price,
                ]);
            }
        }

        $order->update([
            'cost'           => $totalCost,
            'status'         => 'pending',
            'payment_status' => 'unpaid',
        ]);

        return $order->load('products');
    }

    public function deleteOrder(int $orderId): void
    {
        $order = Order::with('products')->findOrFail($orderId);

        $order->products()->delete();
        EventService::where('order_id', $orderId)->delete();
        $order->delete();
    }

    public function acceptOrder(int $orderId): Order
    {
        $provider = Auth::user();
        $order = Order::with('service', 'owner.wallet')->findOrFail($orderId);

        if ($order->status === 'accepted' || $order->payment_status === 'paid') {
            throw new RuntimeException('Order already accepted or paid.');
        }

        Auth::setUser($order->owner);
        $paymentResponse = app(PaymentController::class)
            ->payForOrder(new Request(['order_id' => $order->id]));

        if ($paymentResponse->getStatusCode() !== 200) {
            Auth::setUser($provider);
            throw new RuntimeException('Payment failed.');
        }

        Auth::setUser($provider);
        $order->update(['status' => 'accepted']);

        return $order;
    }

    public function rejectOrder(int $orderId): Order
    {
        $order = Order::with('service')->findOrFail($orderId);
        if ($order->status === 'accepted' || $order->payment_status === 'paid') {
            throw new RuntimeException('Cannot reject paid or accepted order.');
        }

        $order->update(['status' => 'rejected']);
        return $order;
    }

 public function listProviderOrders(int $providerId,int $serviceId ,?string $status = null)
{
   $query = Order::with(['service', 'owner', 'products.product'])
    ->whereHas('service', function ($q) use ($providerId, $serviceId) {
        $q->where('provider_id', $providerId)
          ->where('id', $serviceId); 
    });

    if ($status) {
        $query->where('status', $status);
    }

    return $query->get();
}

     public function listOwnerOrdersByEvent(int $ownerId, int $eventId, ?string $status = null)
    {
        $event = Event::findOrFail($eventId);

        $ordersQuery = $event->orders()
            ->where('owner_id', $ownerId)
            ->with(['service', 'owner', 'products.product']);

        if ($status) {
            $ordersQuery->where('status', $status);
        }

        return $ordersQuery->get();
    }
}
