@include('layout.header')
    <h3 class="custom_h3">Detail Penerbit</h3>
    <table class="custom_table">
      <tbody>
        <tr>
          <td width="150px" class="custom_td1">Nama penerbit</td>
          <td width="2px" class="custom_td1">:</td>
          <td class="custom_td1">{{ $penerbit->nama_penerbit }}</td>
        </tr>
      </tbody>
    </table>
@include('layout.footer')
