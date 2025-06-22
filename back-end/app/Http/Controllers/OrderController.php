<?php

namespace App\Http\Controllers;

use App\Http\Requests\StoreOrderRequest;
use App\Http\Requests\UpdateOrderRequset;
use App\Models\EventService;
use App\Models\Order;
use App\Models\Product;
use App\Models\User;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;

class OrderController extends Controller
{
  public function store(StoreOrderRequest $request)
{
    $data = $request->validated();
    $user = Auth::user();
    $totalCost = 0;

   
    $order = Order::create([
        'owner_id' => $user->id,
        'service_id' => $data['service_id'],
        'cost' => 0,
        'status' => 'pending',
        'payment_status' => 'unpaid',
    ]);

    
    foreach ($data['products'] as $item) {
        $product = Product::findOrFail($item['id']);
        $cost = $product->price * $item['quantity'];
        $totalCost += $cost;

        $order->products()->create([
            'product_id' => $product->id,
            'quantity' => $item['quantity'],
            'price' => $product->price,
        ]);
    }

   
    $order->update(['cost' => $totalCost]);

   
    EventService::create([
        'event_id' => $data['event_id'],
        'service_id' => $data['service_id'],
        'order_id' => $order->id,
    ]);

    return response()->json([
        'message' => 'Order created successfully',
        'order' => $order
    ], 201);
}

public function update(UpdateOrderRequset $request ,$id){
    $user=Auth::user();
    $data=$request->validated();
    $order=Order::with('products')->findOrFail($id);
    $existingProducts = $order->products->keyBy('product_id');
    $totalCost = 0;
    foreach($data['products'] as $item){
        $productId = $item['id'];
        $quantity = $item['quantity'];
        $product = Product::findOrFail($productId);
        if($quantity===0){
            if ($existingProducts->has($productId)){
                $existingProducts[$productId]->delete();
            } continue;

        }
        $price=$product->price;
        $totalCost+=$price*$quantity;
        if ($existingProducts->has($productId)){
            $existingProducts[$productId]->update([
                'quantity'=>$quantity,
                'price'=>$price
            ]);
        }else {
           $order->products()->create([
            'product_id' => $productId,
                'quantity' => $quantity,
                'price' => $price,
           ]);
        }
    }
          $order->update([
        'cost' => $totalCost,
        'status' => 'pending',
        'payment_status' => 'unpaid',
    ]);
     return response()->json([
        'message' => 'Order updated successfully',
        'order' => $order->load('products')
    ]);
}
public function destroy($id){
    $user=Auth::user();
    $order=Order::with('products')->findOrFail($id);
    $order->products()->delete();
    EventService::where('order_id',$order->id)->delete();
    $order->delete();
    return response()->json(['message' => 'Order deleted successfully']);
}

public function acceptOrder($id)
{
    $provider = Auth::user();
    $order = Order::with('service', 'owner.wallet')->findOrFail($id);

    if ($order->status === 'accepted') {
        return response()->json(['error' => 'Order already accepted'], 400);
    }

    if ($order->payment_status === 'paid') {
        return response()->json(['error' => 'Order already paid'], 400);
    }

    Auth::setUser($order->owner);

    $paymentRequest = new Request([
        'order_id' => $order->id,
    ]);

    $paymentResponse = app(PaymentController::class)->payForOrder($paymentRequest);

    if ($paymentResponse->getStatusCode() !== 200) {
        return $paymentResponse;
    }

    Auth::setUser($provider);

  
    $order->update([
        'status' => 'accepted',
    ]);

    return response()->json(['message' => 'Order accepted and paid successfully']);
}
public function rejectOrder($id)
{
    $provider = Auth::user();
    $order = Order::with('service')->findOrFail($id);

    if ($order->status === 'accepted' || $order->payment_status === 'paid') {
        return response()->json(['error' => 'Cannot reject a paid or accepted order'], 400);
    }

    $order->update([
        'status' => 'rejected',
    ]);

    return response()->json(['message' => 'Order rejected successfully']);
}
public function indexProviderOrder(){
    $provider=Auth::user();
    $orders=Order::with(['service','owner','products'])
    ->whereHas('service',function ($query)use($provider){
        $query->where('provider_id',$provider->id);
    })->get();
    
    return response()->json([
        'orders' => $orders
    ]);

}
public function indexOwnerOrder(){
    $eventOwner=Auth::user();
    $orders=Order::with(['service','products','eventService.event'])
    ->where('owner_id',$eventOwner->id)->get();
    
    return response()->json([
        'orders' => $orders
    ]);
}
}
