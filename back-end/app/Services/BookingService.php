<?php

namespace App\Services;

use Exception;
use App\Models\Booking;
use Illuminate\Support\Facades\File;
use App\Models\BookingTicket;
use App\Models\Ticket;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\DB;
use Illuminate\Http\Request;
use App\Http\Controllers\PaymentController;
use Illuminate\Support\Str;
use SimpleSoftwareIO\QrCode\Facades\QrCode;
use Spatie\Browsershot\Browsershot;

class BookingService
{
    public function createBooking(array $data)
    {
        return DB::transaction(function () use ($data) {
            $user = Auth::user();
            $totalCost = 0;

            foreach ($data['tickets'] as $item) {
                $ticket = Ticket::findOrFail($item['ticket_id']);
                $totalCost += $ticket->price * $item['quantity'];
            }
        $qrToken=(string) Str::uuid();
            $booking = Booking::create([
                'user_id' => $user->id,
                'event_id' => $data['event_id'],
                'cost' => $totalCost,
                'payment_status' => 'unpaid',
                'status' => 'pending',
                'qr_token'=>$qrToken,
            ]);

            foreach ($data['tickets'] as $item) {
                BookingTicket::create([
                    'booking_id' => $booking->id,
                    'ticket_id' => $item['ticket_id'],
                    'quantity' => $item['quantity'],
                ]);
            }

            $paymentController = app(PaymentController::class);
            $payRequest = new Request(['booking_id' => $booking->id]);
            $payResponse = $paymentController->payForBooking($payRequest);

            if ($payResponse->getStatusCode() !== 200) {
                throw new \Exception("Payment failed");
            } 
            $folder=storage_path("app/public/qrcodes/");
                if (!File::exists($folder)) {
            File::makeDirectory($folder, 0755, true);
        }
        $svgPath = $folder . "{$qrToken}.svg";
        $pngPath = $folder . "{$qrToken}.png";
        $svg=QrCode::format('svg')->size('300')->margin(5)->generate($qrToken);
        File::put($svgPath,$svg);
        Browsershot::html($svg)
         ->setNodeBinary('C:\\Program Files\\nodejs\\node.exe') 
            ->windowSize(300, 300)
            ->waitUntilNetworkIdle()
            ->save($pngPath);
            File::delete($svgPath);
            $booking->qr_code="{$qrToken}.png";
            $booking->save();
            return $booking->refresh()->load('bookingTickets');
        });
    }

    public function updateBooking($id, array $data)
    {
        return DB::transaction(function () use ($id, $data) {
            $booking = Booking::with(['bookingTickets.ticket.event.owner.wallet', 'user.wallet'])->findOrFail($id);
            $oldCost = $booking->cost;
            $totalCost = 0;

            $existingTickets = $booking->bookingTickets->keyBy('ticket_id');

            foreach ($data['tickets'] as $item) {
                $ticket = Ticket::findOrFail($item['ticket_id']);
                $quantity = $item['quantity'];

                if ($quantity === 0) {
                    if ($existingTickets->has($item['ticket_id'])) {
                        $existingTickets[$item['ticket_id']]->delete();
                    }
                    continue;
                }

                $totalCost += $ticket->price * $quantity;

                if ($existingTickets->has($item['ticket_id'])) {
                    $existingTickets[$item['ticket_id']]->update(['quantity' => $quantity]);
                } else {
                    BookingTicket::create([
                        'booking_id' => $booking->id,
                        'ticket_id' => $item['ticket_id'],
                        'quantity' => $quantity,
                    ]);
                }
            }

            $booking->update([
                'cost' => $totalCost,
                'payment_status' => 'unpaid',
                'status' => 'pending',
            ]);

            $paymentController = app(PaymentController::class);

            if ($totalCost > $oldCost) {
                $diff = $totalCost - $oldCost;
                $partialPayResponse = $paymentController->partialPayForBooking($booking, $diff);
                if ($partialPayResponse->getStatusCode() !== 200) {
                    throw new Exception("Partial payment failed");
                }
            } elseif ($totalCost < $oldCost) {
                $diff = $oldCost - $totalCost;
                $partialRefundResponse = $paymentController->partialRefundBooking($booking, $diff);
                if ($partialRefundResponse->getStatusCode() !== 200) {
                    throw new Exception("Partial refund failed");
                }
            }

            return $booking->refresh()->load('bookingTickets');
        });
    }

    public function deleteBooking($id)
    {
        return DB::transaction(function () use ($id) {
            $booking = Booking::with('bookingTickets')->findOrFail($id);

            $paymentController = app(PaymentController::class);
            $refundResponse = $paymentController->refundBooking(new Request(['booking_id' => $booking->id]));

            if ($refundResponse->getStatusCode() !== 200) {
                throw new Exception("Refund failed");
            }
            if ($booking->qr_code) {
             $qrPath = storage_path('app/public/qrcodes/' . $booking->qr_code);
               if (File::exists($qrPath)) {
                      File::delete($qrPath);
                }
}
            $booking->bookingTickets()->delete();
            $booking->delete();
        });
    }
    public function getBookingForOwner(){
        $user=Auth::user();
        return Booking::with(['evnet','bookingTickets.ticket'])
        ->whereHas('event',function($query)use ($user){
            $query->where('owner_id',$user);
            
        })->latest()->get();
    }
   public function getBookingForUser(){
        $user=Auth::user();
        return Booking::with(['event','bookingTickets.ticket'])
        ->where('user_id',$user->id)
        ->latest()
        ->get();
}
public function getBookingById($id){
    return Booking::with(['event','bookingTickets.ticket'])
      ->findOrFail($id);
}
}
