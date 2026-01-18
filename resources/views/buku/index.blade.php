@include('layout.header')
    <h3 class="custom_h3">Buku</h3>
    <div style="display: flex; justify-content: space-between; align-items: center;">
    <a href="{{ route('buku.create') }}" class="custom_tbl_tbh">Tambah</a>
    <form action="{{ route('buku.index') }}" method="get" class="custom_form">
        <input type="text" name="q" id="" class="custom_cari" placeholder= "Cari Buku">
        <button type="submit" class="custom_tbl_det ml-2">Cari</button>
    </form>
    </div>
    <table class="custom_table">
    <thead>
        <tr class="custom_tr">
        <th class="custom_th">No</th>
        <th class="custom_th">Cover</th>
        <th class="custom_th">Judul Buku</th>
        <th class="custom_th">Pengarang</th>
        <th class="custom_th">Tahun</th>
        <th class="custom_th">Stok</th>
        <th class="custom_th">Penerbit</th>
        <th class="custom_th">Kategori</th>
        <th class="custom_th width=180px">Aksi</th>
        </tr>
    </thead>
    <tbody>
        @foreach ($allBuku as $key => $r)
        <tr>
        <td class="custom_td">{{ $key + $allBuku->firstItem() }}</td>
            <td class="custom_td">
                @if ($r->cover)
                    <img src="{{ asset('storage/' . $r->cover) }}" alt="Cover" width="80">
                @endif
            </td>
        <td class="custom_td">{{ $r->judul }}</td>
        <td class="custom_td">{{ $r->pengarang }}</td>
        <td class="custom_td">{{ $r->tahun_terbit }}</td>
        <td class="custom_td">
            @if ($r->stok > 0)
                <span class="bg-green-100 text-green-800 text-xs font-medium px-2.5 py-0.5 rounded">{{ $r->stok }}</span>
            @else
                <span class="bg-red-100 text-red-800 text-xs font-medium px-2.5 py-0.5 rounded">Habis</span>
            @endif
        </td>
        <td class="custom_td">{{ $r->penerbit->nama_penerbit }}</td>
        <td class="custom_td">{{ $r->kategori->nama_kategori }}</td>
        <td class="custom_td">
            <form action="{{ route('buku.destroy', $r->id) }}" method="POST">
            <a href="{{ route('buku.show', $r->id) }}" class="custom_tbl_det">Detail</a>
            <a href="{{ route('buku.edit', $r->id) }}" class="custom_tbl_edt">Edit</a>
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
        {{ $allBuku->links('vendor.pagination.tailwind') }}
    </div>
@include('layout.footer')
