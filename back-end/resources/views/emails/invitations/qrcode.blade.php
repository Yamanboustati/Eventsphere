@component('mail::message')

<div style="text-align: center; padding-bottom: 20px;">
    <img src="{{ $message->embed(public_path('images/logo.png')) }}" alt="Logo" style="width: 120px;">
</div>

# 🎟️ You're Confirmed!

Hello,  
Thanks for accepting the invitation to:

## <span style="color:#1E676F">{{ $invitation->event->title ?? 'Private Event' }}</span>

<p style="text-align: center; margin: 30px 0;">
    <img src="cid:{{ $qrCodeCid }}" alt="QR Code" style="width: 250px; height: 250px;">
</p>

🕒 **Date & Time:**  
{{ optional($invitation->event->start_datetime)->format('F j, Y \a\t h:i A') ?? 'TBA' }}

📍 **Location:**  
{{ $address ?? 'To Be Announced' }}

---

We look forward to seeing you!  
Thanks,  
**{{ config('app.name') }}**

@endcomponent
