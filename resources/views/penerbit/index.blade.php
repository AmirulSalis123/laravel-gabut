@include('layout.header')
    <h3 class="custom_h3">Penerbit</h3>
    <div style="display: flex; justify-content: space-between; align-items: center;">
    <a href="{{ route('penerbit.create') }}" class="custom_tbl_tbh">Tambah</a>
    <form action="{{ route('penerbit.index') }}" method="get" class="custom_form">
        <input type="text" name="q" id="" class="custom_cari" style="padding: 5px; margin-right:8px;" placeholder= "Cari Penerbit">
        <button type="submit" class="custom_tbl_det ml-2">Cari</button>
    </form>
    </div>
    <table class="custom_table">
      <thead>
        <tr class="custom_tr">
          <th class="custom_th">No</th>
          <th class="custom_th">Nama Penerbit</th>
          <th class="custom_th">Aksi</th>
        </tr>
      </thead>
      <tbody>
        @foreach ($allPenerbit as $key => $r)
        <tr>
          <td class="custom_td">{{ $key + $allPenerbit->firstItem() }}</td>
          <td class="custom_td">{{ $r->nama_penerbit }}</td>
          <td class="custom_td">
            <form action="{{ route('penerbit.destroy', $r->id) }}" method="POST">
            <a href="{{ route('penerbit.show', $r->id) }}" class="custom_tbl_det">Detail</a>
            <a href="{{ route('penerbit.edit', $r->id) }}" class="custom_tbl_edt">Edit</a>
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
        {{ $allPenerbit->links('vendor.pagination.tailwind') }}
    </div>
@include('layout.footer')
