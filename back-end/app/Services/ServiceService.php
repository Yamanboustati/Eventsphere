<?php

namespace App\Services;

use App\Models\Service;
use Illuminate\Support\Facades\Storage;
use Illuminate\Support\Str;

class ServiceService
{
    public function getAllServices()
    {
        return Service::with(['provider', 'category'])->latest()->get();
    }

    public function getServicesByCategory($categoryId)
    {
        return Service::with(['provider', 'category'])
            ->where('category_id', $categoryId)
            ->latest()
            ->get();
    }

    public function getServiceById($id)
    {
        return Service::with(['provider', 'category'])->findOrFail($id);
    }

    public function createService(array $data)
    {
        if (isset($data['photo'])) {
            $data['photo'] = $this->storePhoto($data['photo']);
        }

        return Service::create($data);
    }

    public function updateService(Service $service, array $data)
    {
        if (isset($data['photo'])) {
            $this->deletePhoto($service->photo);
            $data['photo'] = $this->storePhoto($data['photo']);
        }

        $service->update($data);

        return $service;
    }

    public function deleteService(Service $service)
    {
        if ($service->name) {
            $folder = 'product/' . Str::slug($service->name);
            if (Storage::disk('public')->exists($folder)) {
                Storage::disk('public')->deleteDirectory($folder);
            }
        }

        $this->deletePhoto($service->photo);
        $service->delete();
    }

    public function getProviderServices($providerId)
    {
        return Service::where('provider_id', $providerId)->get();
    }

    protected function storePhoto($photo)
    {
        return $photo->store('services', 'public');
    }

    protected function deletePhoto($photoPath)
    {
        if ($photoPath) {
            Storage::disk('public')->delete($photoPath);
        }
    }
    public function search(string $query)
    {
        return Service::with(['provider', 'category'])
            ->where('is_available', true)
            ->where(function ($q) use ($query) {
                $q->where('name', 'LIKE', "%{$query}%")
                  ->orWhere('description', 'LIKE', "%{$query}%");
            })
            ->latest()
            ->get();
    }
}
