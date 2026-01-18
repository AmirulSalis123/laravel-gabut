<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <meta http-equiv="X-UA-Compatible" content="ie=edge">
  <title>Form Login</title>
  @vite(['resources/css/app.css'])
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
</head>
<body class="custom_bl">
<div class="custom_dl">
    <h1 class="custom_hl">Form Login</h1>
    <form action="{{ route('login.proses') }}" method="post">
      @csrf
        <div class="custom_div">
            <label for="" class="custom_ll">Email:</label>
            <input type="text" name="email" value="{{ old('email') }}" placeholder="Masukkan email" class="custom_login">
            @error('email')
                <div class="text-red-500 mt-1 text-sm">{{ $message }}</div>
            @enderror
        </div>
        <div class="custom_div relative">
            <label for="" class="custom_ll">Password:</label>
            <div class="relative">
              <input type="password" name="password" id="password" placeholder="Masukkan password" class="custom_login">
              <button type="button" id="togglePassword" class="custom_pl">
                <i class="far fa-eye-slash" id="eyeIcon"></i>
              </button>
              @error('password')
                <div class="text-red-500 mt-1 text-sm">{{ $message }}</div>
            @enderror
            </div>
        </div>
      <button type="submit" class="custom_sl">Login</button>
    </form>
</div>

<script>
  document.getElementById('togglePassword').addEventListener('click', function() {
    const passwordInput = document.getElementById('password');
    const eyeIcon = document.getElementById('eyeIcon');

    if (passwordInput.type === 'password') {
      passwordInput.type = 'text';
      eyeIcon.classList.remove('fa-eye-slash');
      eyeIcon.classList.add('fa-eye');
    } else {
      passwordInput.type = 'password';
      eyeIcon.classList.remove('fa-eye');
      eyeIcon.classList.add('fa-eye-slash');
    }
  });
</script>
    @include('sweetalert::alert')
</body>
</html>
