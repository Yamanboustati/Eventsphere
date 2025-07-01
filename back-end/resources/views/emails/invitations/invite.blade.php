@component('mail::message')

<div style="text-align: center;">
<img src="{{ $message->embed(public_path('images/logo.png')) }}" alt="Logo" style="width:150px;">


</div>

# 🎉 You're Invited to:  
## <span style="color:#1E676F">{{ $invitation->event->title ?? 'Private Event' }}</span>

{{ $invitation->event->description ?? 'You have been invited to an exclusive event.' }}

---
📍 **Location:** {{ $address ?? 'TBA' }}  
🕒 **Time:** {{ $formattedTime ?? 'Soon' }}


---

<div style="text-align: center; margin-top: 30px;">
    <a href="{{ $url }}" style="
        display: inline-block;
        background-color: #05A5B3;
        color: white;
        padding: 12px 24px;
        border-radius: 6px;
        text-decoration: none;
        font-weight: bold;
    ">
        📅 View & Respond
    </a>
</div>

Thanks,  
**{{ config('app.name') }}**

@endcomponent
