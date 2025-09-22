<?php

namespace App\Http\Controllers;

use App\Models\DataLahanModel;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;

class DataLahanController extends Controller
{
    // Tampilkan semua data lahan
    public function index()
    {
        $data = DataLahanModel::where('user_id', Auth::id())->get();
        return response()->json($data);
    }

    // Simpan data lahan baru
    public function store(Request $request)
    {
        $validated = $request->validate([
            'nama_lahan' => 'required|string',
            'luas_lahan' => 'required|numeric',
            'tanggal_tanam' => 'required|date',
            'koordinat' => 'required|string',
        ]);

        $validated['user_id'] = Auth::id();
        $data = DataLahanModel::create($validated);
        return response()->json($data, 201);
    }

    // Tampilkan detail data lahan
    public function show($id)
    {
        $data = DataLahanModel::where('user_id', Auth::id())->findOrFail($id);
        return response()->json($data);
    }

    // Update data lahan
    public function update(Request $request, $id)
    {
        $data = DataLahanModel::where('user_id', Auth::id())->findOrFail($id);
        $validated = $request->validate([
            'nama_lahan' => 'sometimes|required|string',
            'luas_lahan' => 'sometimes|required|numeric',
            'tanggal_tanam' => 'sometimes|required|date',
            'koordinat' => 'sometimes|required|string',
        ]);
        $data->update($validated);
        return response()->json($data);
    }

    // Hapus data lahan
    public function destroy($id)
    {
        $data = DataLahanModel::where('user_id', Auth::id())->findOrFail($id);
        $data->delete();
        return response()->json(['message' => 'Data lahan berhasil dihapus']);
    }
} 