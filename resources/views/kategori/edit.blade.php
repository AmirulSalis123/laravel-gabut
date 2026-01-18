@include('layout.header')
    <h3 class="custom_h3">Edit Kategori</h3>
    <form action="{{ route('kategori.update', $kategori->id) }}" method="post">
      @csrf
      @method('PUT')
      <div class="custom_div">
        <label for="" class="custom_label">Nama Kategori</label>
        <input type="text" name="nama_kategori" id="" class="custom_input" value="{{ $kategori->nama_kategori }}">
      </div>
      <button type="submit" class="custom_tbl_tbh">Ubah</button>
    </form>
@include('layout.footer')
