@include('layout.header')
    <h3 class="custom_h3">Edit Penerbit</h3>
    <form action="{{ route('penerbit.update', $penerbit->id) }}" method="post">
      @csrf
      @method('PUT')
      <div class="custom_div">
        <label for="" class="custom_label">Nama Penerbit</label>
        <input type="text" name="nama_penerbit" id="" class="custom_input" value="{{ $penerbit->nama_penerbit }}">
      </div>
      <button type="submit" class="custom_tbl_tbh">Ubah</button>
    </form>
@include('layout.footer')
