<!DOCTYPE html>
<html lang="en" class="scroll-smooth">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1" />
  <title>Event Invitation</title>
  <script src="https://cdn.tailwindcss.com/3.4.16"></script>
  <script>
    tailwind.config = {
      theme: {
        extend: {
          colors: {
            primary: "#00838F",
            secondary: "#FFFBEF",
          },
          borderRadius: {
            button: "8px",
          },
        },
      },
    };
  </script>
  <style>
    body {
      font-family: 'Nunito', sans-serif;
      background: linear-gradient(135deg, #F9FBFF 0%, #E6F0F3 100%);
      min-height: 100vh;
    }
  </style>
</head>
<body>
  <div class="max-w-md mx-auto mt-16 bg-white rounded-2xl shadow-xl p-6">
    <!-- Logo -->
    <div class="flex justify-center mb-8">
      <img src="{{ asset('images/logo.png') }}" alt="Logo" class="w-24 h-auto object-contain" />
    </div>
    <!--image-->
@if($invitation->event->banner_image)
  <div class="mb-8 rounded-xl overflow-hidden shadow-md">
    <img 
      src="{{ asset('storage/' . $invitation->event->banner_image) }}" 
      alt="Event Banner" 
      class="w-full object-cover h-48"
    />
  </div>
@endif
    <!-- Event Title -->
    <h1 class="text-3xl font-bold text-primary text-center mb-4">
      {{ $invitation->event->title ?? 'Private Event' }}
    </h1>

    <!-- Event Description -->
    <p class="text-gray-700 text-center mb-6">
      {{ $invitation->event->description ?? 'You have been invited to an exclusive event.' }}
    </p>
    <!-- Host Name -->
@if($invitation->event->owner)
  <div class="flex items-center justify-center gap-3 text-center text-sm text-gray-500 mb-6">
    <img
      src="{{ $invitation->event->owner->profile_photo 
                ? asset('storage/' . $invitation->event->owner->profile_photo) 
                : asset('images/avatar.png') }}"
      alt="Owner Avatar"
      class="w-8 h-8 rounded-full object-cover"
    />
    <span>
      Hosted by 
      <span class="font-semibold text-primary">
        {{ $invitation->event->owner->name }}
      </span>
    </span>
  </div>
@endif


    <!-- Event Details -->
    <div class="space-y-4 text-gray-800 mb-6">
      <div class="flex items-center gap-3">
        <svg class="w-6 h-6 text-primary" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24"
          stroke-linecap="round" stroke-linejoin="round">
          <rect x="3" y="4" width="18" height="18" rx="2" ry="2"></rect>
          <line x1="16" y1="2" x2="16" y2="6"></line>
          <line x1="8" y1="2" x2="8" y2="6"></line>
          <line x1="3" y1="10" x2="21" y2="10"></line>
        </svg>
        <span>
{{ optional($invitation->event->start_datetime)->format('F j, Y \a\t h:i A') ?? 'Date & Time TBA' }}

        </span>
      </div>
      <div class="flex items-center gap-3">
        <svg class="w-6 h-6 text-primary" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24"
          stroke-linecap="round" stroke-linejoin="round">
          <path d="M21 10c0 6-9 12-9 12S3 16 3 10a9 9 0 1 1 18 0z"></path>
          <circle cx="12" cy="10" r="3"></circle>
        </svg>
      @if($address)
    <p>Location: {{ $address }}</p>
@endif
      </div>
    </div>

    <!-- Response Form -->
    <form method="POST" action="{{ url()->current() }}" class="space-y-4">
      @csrf
      <button
        type="submit"
        name="response"
        value="accepted"
        class="w-full bg-primary text-white py-3 rounded-button font-semibold hover:bg-[#00696b] transition"
      >
        Accept Invitation
      </button>
      <button
        type="submit"
        name="response"
        value="rejected"
        class="w-full border-2 border-primary text-primary py-3 rounded-button font-semibold hover:bg-primary hover:text-white transition"
      >
        Decline Invitation
      </button>
    </form>
  </div>
</body>
</html>
