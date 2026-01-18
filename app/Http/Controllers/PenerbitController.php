<?php

namespace App\Http\Controllers;

use App\Models\Penerbit;
use Illuminate\Http\Request;
use RealRashid\SweetAlert\Facades\Alert;

class PenerbitController extends Controller
{
    /**
     * Display a listing of the resource.
     */
    public function index(Request $request)
    {
    $query = $request->input('q');

    if ($query) {
        $allPenerbit = Penerbit::where(function($queryBuilder) use ($query) {
            $queryBuilder->where('nama_penerbit', 'like', '%' . $query . '%');
        })->paginate(5);

        $allPenerbit->appends(['q' => $query]);
    } else {
        $allPenerbit = Penerbit::latest()->paginate(5);
    }
        return view('penerbit.index', compact('allPenerbit'));
    }

    /**
     * Show the form for creating a new resource.
     */
    public function create()
    {
        return view('penerbit.create');
    }

    /**
     * Store a newly created resource in storage.
     */
    public function store(Request $request)
    {
        $validated = $request->validate([
            'nama_penerbit' => 'required|max:100',
        ],[
            'nama_penerbit.required' => 'Nama penerbit harus diisi',
        ]);

        penerbit::create($validated);

        Alert::toast('Penerbit Berhasil Ditambahkan', 'Success')->autoClose(3000);

        return redirect()->route('penerbit.index');
    }

    /**
     * Display the specified resource.
     */
    public function show(Penerbit $penerbit)
    {
        return view('penerbit.show', compact('penerbit'));
    }

    /**
     * Show the form for editing the specified resource.
     */
    public function edit(Penerbit $penerbit)
    {
        return view('penerbit.edit', compact('penerbit'));
    }

    /**
     * Update the specified resource in storage.
     */
    public function update(Request $request, Penerbit $penerbit)
    {
        $validated = $request->validate([
            'nama_penerbit' => 'required|max:100',
        ]);

        $penerbit->update($validated);

        Alert::toast('Penerbit Berhasil Diubah', 'Success')->autoClose(3000);

        return redirect()->route('penerbit.index');

    }

    /**
     * Remove the specified resource from storage.
     */
    public function destroy(Penerbit $penerbit)
    {
        $penerbit->delete();

        Alert::toast('Penerbit Berhasil Dihapus', 'Success')->autoClose(3000);

        return redirect()->route('penerbit.index');
    }
}
