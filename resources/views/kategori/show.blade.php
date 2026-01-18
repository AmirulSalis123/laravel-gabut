@include('layout.header')
    <h3 class="custom_h3">Detail Kategori</h3>
    <table class="custom_table">
      <tbody>
        <tr>
          <td width="150px" class="custom_td1">Nama kategori</td>
          <td width="2px" class="custom_td1">:</td>
          <td class="custom_td1">{{ $kategori->nama_kategori }}</td>
        </tr>
      </tbody>
    </table>
@include('layout.footer')
