<?php

namespace App\Http\Controllers;

use Illuminate\Support\Str;
use Illuminate\Support\Facades\Storage;
use App\Http\Requests\StoreServiceRequest;
use App\Http\Requests\UpdateServiceRequest;
use App\Models\Service;
use App\Services\ServiceService;
use Illuminate\Support\Facades\Auth;

class ServiceController extends Controller
{
    protected $serviceService;

    public function __construct(ServiceService $serviceService)
    {
        $this->serviceService = $serviceService;
    }

    public function index()
    {
        $services = $this->serviceService->getAllServices();
        return response()->json($services);
    }

    public function indexByCategory($categoryId)
    {
        $services = $this->serviceService->getServicesByCategory($categoryId);
        return response()->json($services);
    }

    public function show($id)
    {
        $service = $this->serviceService->getServiceById($id);
        return response()->json($service);
    }

    public function store(StoreServiceRequest $request)
    {
        $user = Auth::user();

        $data = $request->validated();
        $data['provider_id'] = $user->id;

        if ($request->hasFile('photo')) {
            $data['photo'] = $request->file('photo');
        }

        $service = $this->serviceService->createService($data);

        return response()->json($service, 201);
    }

    public function update(UpdateServiceRequest $request, $id)
    {
        $service = Service::findOrFail($id);

        $data = $request->validated();

        if ($request->hasFile('photo')) {
            $data['photo'] = $request->file('photo');
        }

        $data['photo'] = $request->file('photo')->store('services', 'public');

        $service->update($data);
        return response()->json([
            'message' => ' the service updated successfully',
            'service' => $service
        ]);
    }

    public function destroy($id)
    {
        $user = Auth::user();
        $service = Service::findOrFail($id);
        if ($service->name) {
            $folder = 'product/' . Str::slug($service->name);
            if (Storage::disk('public')->exists($folder)) {
                Storage::disk('public')->deleteDirectory($folder);
            }
        }
        if ($service->photo) {
            Storage::disk('public')->delete($service->photo);
        }
        $service->delete();

        return response()->json(['message' => 'deleted successfully']);
    }
    public function showProviderServices()
    {
        $user = Auth::user();
        $services = $user->services;
        return response()->json($services);
    }
}
