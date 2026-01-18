@include('layout.header')
    <h3 class="custom_h3">Buat Penerbit</h3>
    <form action="{{ route('penerbit.store') }}" method="post">
      @csrf
      <div class="custom_div">
        <label for="" class="custom_label">Nama Penerbit</label>
        <input type="text" name="nama_penerbit" value="{{ old('nama_penerbit') }}"
        id="" placeholder="Masukkan nama Penerbit" class="custom_input @error('nama_penerbit')
            custom_validasi
        @enderror">
        @error('nama_penerbit')
            <div class="mt-1 text-red 500 text-sm">{{ $message }}</div>
        @enderror
      </div>
      <button type="submit" class="custom_tbl_tbh">Simpan</button>
    </form>
@include('layout.footer')
