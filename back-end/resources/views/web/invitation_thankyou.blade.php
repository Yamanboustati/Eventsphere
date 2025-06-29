<!DOCTYPE html>
<html lang="en" class="scroll-smooth">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1" />
  <title>Thank You</title>
  <script src="https://cdn.tailwindcss.com/3.4.16"></script>
  <style>
    body {
      font-family: 'Nunito', sans-serif;
      background: linear-gradient(135deg, #F0FAFF 0%, #E0F7FA 100%);
      min-height: 100vh;
    }
  </style>
</head>
<body class="flex items-center justify-center px-4">
  <div class="max-w-md mx-auto bg-white rounded-2xl shadow-xl p-8 mt-24 text-center">
    
    <!-- Checkmark Icon -->
    <div class="flex justify-center mb-6">
      <svg class="w-16 h-16 text-green-500" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24">
        <path stroke-linecap="round" stroke-linejoin="round" d="M5 13l4 4L19 7" />
      </svg>
    </div>

    <h1 class="text-3xl font-bold text-gray-800 mb-4">Thank You!</h1>

    <p class="text-gray-600 text-lg mb-6">
      You have <span class="font-semibold text-primary">{{ $status }}</span> the invitation.
    </p>

  </div>
</body>
</html>
