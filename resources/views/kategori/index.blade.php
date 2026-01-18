@include('layout.header')
    <h3 class="custom_h3">Kategori</h3>
    <div style="display: flex; justify-content: space-between; align-items: center;">
    <a href="{{ route('kategori.create') }}" class="custom_tbl_tbh">Tambah</a>
    <form action="{{ route('kategori.index') }}" method="get" class="custom_form">
        <input type="text" name="q" id="" class="custom_cari" style="padding: 5px; margin-right:8px;" placeholder= "Cari Kategori">
        <button type="submit" class="custom_tbl_det ml-2">Cari</button>
    </form>
    </div>
    <table class="custom_table">
      <thead>
        <tr class="custom_tr">
          <th class="custom_th">No</th>
          <th class="custom_th">Nama Kategori</th>
          <th class="custom_th">Aksi</th>
        </tr>
      </thead>
      <tbody>
        @foreach ($allKategori as $key => $r)
        <tr>
          <td class="custom_td">{{ $key + $allKategori->firstItem() }}</td>
          <td class="custom_td">{{ $r->nama_kategori }}</td>
          <td class="custom_td">
            <form action="{{ route('kategori.destroy', $r->id) }}" method="POST">
            <a href="{{ route('kategori.show', $r->id) }}" class="custom_tbl_det">Detail</a>
            <a href="{{ route('kategori.edit', $r->id) }}" class="custom_tbl_edt">Edit</a>
            @csrf
            @method('DELETE')
            <button type="submit" class="custom_tbl_hps">Hapus</button>
            </form>
          </td>
        </tr>
        @endforeach
      </tbody>
    </table>
    <div class="mt-3">
        {{ $allKategori->links('vendor.pagination.tailwind') }}
    </div>
@include('layout.footer')
