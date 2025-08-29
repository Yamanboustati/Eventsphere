<?php

namespace App\Http\Controllers;

use Illuminate\Support\Str;
use Illuminate\Support\Facades\Storage;
use App\Http\Requests\StoreServiceRequest;
use App\Http\Requests\UpdateServiceRequest;
use App\Models\Service;
use App\Services\ServiceService;
use Illuminate\Support\Facades\Auth;
use Illuminate\Http\Request;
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
        return response()->json([
            'message' => __('messages.services_listed_successfully'),
            'services' => $services
        ]);
    }

    public function indexByCategory($categoryId)
    {
        $services = $this->serviceService->getServicesByCategory($categoryId);
        return response()->json([
            'message' => __('messages.services_listed_successfully'),
            'services' => $services
        ]);
    }

    public function show($id)
    {
        $service = $this->serviceService->getServiceById($id);
        return response()->json([
            'message' => __('messages.service_details'),
            'service' => $service
        ]);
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

        return response()->json([
            'message' => __('messages.service_created_successfully'),
            'service' => $service,
        ], 201);
    }

    public function update(UpdateServiceRequest $request, $id)
    {
        $service = Service::findOrFail($id);

        $data = $request->validated();

        if ($request->hasFile('photo')) {
            $data['photo'] = $request->file('photo');
        }

        $updatedService = $this->serviceService->updateService($service, $data);

        return response()->json([
            'message' => __('messages.service_updated_successfully'),
            'service' => $updatedService
        ]);
    }

    public function destroy($id)
    {
        $service = Service::findOrFail($id);

        $this->serviceService->deleteService($service);

        return response()->json([
            'message' => __('messages.service_deleted_successfully')
        ]);
    }

    public function showProviderServices()
    {
        $user = Auth::user();
        $services = $this->serviceService->getProviderServices($user->id);

        return response()->json([
            'message' => __('messages.provider_services_listed'),
            'services' => $services,
        ]);
    }
    public function searchService(Request $request)
    {
        $request->validate([
            'query' => 'required|string|min:1',
        ]);

        $query = $request->input('query');

        $services = $this->serviceService->search($query);

        return response()->json([
            'data' => $services,
        ]);
    }
}
