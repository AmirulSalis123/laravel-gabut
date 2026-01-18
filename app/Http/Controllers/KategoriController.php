<?php

namespace App\Http\Controllers;

use App\Models\Kategori;
use Illuminate\Http\Request;
use RealRashid\SweetAlert\Facades\Alert;

class KategoriController extends Controller
{
    /**
     * Display a listing of the resource.
     */
    public function index(Request $request)
    {
    $query = $request->input('q');

    if ($query) {
        $allKategori = Kategori::where(function($queryBuilder) use ($query) {
            $queryBuilder->where('nama_kategori', 'like', '%' . $query . '%');
        })->paginate(5);

        $allKategori->appends(['q' => $query]);
    } else {
        $allKategori = Kategori::latest()->paginate(5);
    }
        return view('kategori.index', compact('allKategori'));
    }

    /**
     * Show the form for creating a new resource.
     */
    public function create()
    {
        return view('kategori.create');
    }

    /**
     * Store a newly created resource in storage.
     */
    public function store(Request $request)
    {
        $validated = $request->validate([
            'nama_kategori' => 'required|max:100',
        ],[
            'nama_kategori.required' => 'Nama kategori harus diisi',
        ]);

        Kategori::create($validated);

        Alert::toast('Kategori Berhasil Ditambahkan', 'Success')->autoClose(3000);

        return redirect()->route('kategori.index');
    }

    /**
     * Display the specified resource.
     */
    public function show(Kategori $kategori)
    {
        return view('kategori.show', compact('kategori'));
    }

    /**
     * Show the form for editing the specified resource.
     */
    public function edit(Kategori $kategori)
    {
        return view('kategori.edit', compact('kategori'));
    }

    /**
     * Update the specified resource in storage.
     */
    public function update(Request $request, Kategori $kategori)
    {
        $validated = $request->validate([
            'nama_kategori' => 'required|max:100',
        ]);

        $kategori->update($validated);

        Alert::toast('Kategori Berhasil Diubah', 'Success')->autoClose(3000);

        return redirect()->route('kategori.index');

    }

    /**
     * Remove the specified resource from storage.
     */
    public function destroy(Kategori $kategori)
    {
        $kategori->delete();

        Alert::toast('Kategori Berhasil Dihapus', 'Success')->autoClose(3000);

        return redirect()->route('kategori.index');
    }
}
