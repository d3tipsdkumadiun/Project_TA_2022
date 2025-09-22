<?php

namespace App\Http\Controllers;

use App\Models\BusinessModel;
use Illuminate\Http\Request;
use Illuminate\Http\JsonResponse;

class BusinessController extends Controller
{
    protected $businessModel;

    public function __construct()
    {
        $this->businessModel = new BusinessModel();
    }

    public function index(): JsonResponse
    {
        $businesses = $this->businessModel->all();
        return response()->json($businesses);
    }

    public function show($id): JsonResponse
    {
        $business = $this->businessModel->find($id);
        if (!$business) {
            return response()->json(['message' => 'Business not found'], 404);
        }
        return response()->json($business);
    }

    public function create(Request $request): JsonResponse
    {
        $data = $request->all();
        $business = $this->businessModel->create($data);
        return response()->json(['message' => 'Business created successfully', 'data' => $business], 201);
    }

    public function update(Request $request, $id): JsonResponse
    {
        $business = $this->businessModel->find($id);
        if (!$business) {
            return response()->json(['message' => 'Business not found'], 404);
        }
        
        $data = $request->all();
        $business->update($data);
        return response()->json(['message' => 'Business updated successfully', 'data' => $business]);
    }

    public function delete($id): JsonResponse
    {
        $business = $this->businessModel->find($id);
        if (!$business) {
            return response()->json(['message' => 'Business not found'], 404);
        }
        
        $business->delete();
        return response()->json(['message' => 'Business deleted successfully']);
    }
}