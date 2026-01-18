@include('layout.header')
<h2 class="text-xl font-bold">Selamat Datang, {{ Auth::user()->name }}!</h2>
@include('layout.footer')
