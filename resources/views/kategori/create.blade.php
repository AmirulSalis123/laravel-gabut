@include('layout.header')
    <h3 class="custom_h3">Buat Kategori</h3>
    <form action="{{ route('kategori.store') }}" method="post">
      @csrf
      <div class="custom_div">
        <label for="" class="custom_label">Nama Kategori</label>
        <input type="text" name="nama_kategori" value="{{ old('nama_kategori') }}"
        id="" placeholder="Masukkan nama kategori" class="custom_input @error('nama_kategori')
            custom_validasi
        @enderror">
        @error('nama_kategori')
            <div class="mt-1 text-red 500 text-sm">{{ $message }}</div>
        @enderror
    </div>
      <button type="submit" class="custom_tbl_tbh">Simpan</button>
    </form>
@include('layout.footer')
