<?php

namespace App\Services;

use App\Models\Product;
use App\Models\Service;
use Illuminate\Support\Facades\Storage;
use Illuminate\Support\Str;

class ProductService
{
    public function getProductsByServiceId($serviceId)
    {
        $service = Service::findOrFail($serviceId);
        return $service->products;
    }

    public function getProduct($serviceId, $productId)
    {
        return Product::where('service_id', $serviceId)->findOrFail($productId);
    }

    public function createProduct($serviceId, array $data)
    {
        $service = Service::findOrFail($serviceId);

        if (isset($data['photo'])) {
            $data['photo'] = $this->storePhoto($data['photo'], $service->name);
        }

        return $service->products()->create($data);
    }

    public function updateProduct($serviceId, $productId, array $data)
    {
        $service = Service::findOrFail($serviceId);
        $product = Product::findOrFail($productId);

        if (isset($data['photo'])) {
            $this->deletePhoto($product->photo);
            $data['photo'] = $this->storePhoto($data['photo'], $service->name);
        }

        $product->update($data);

        return $product;
    }

    public function deleteProduct($serviceId, $productId)
    {
        $product = Product::where('service_id', $serviceId)->findOrFail($productId);

        $this->deletePhoto($product->photo);

        $product->delete();
    }

    protected function storePhoto($photo, $serviceName)
    {
        $folder = 'product/' . Str::slug($serviceName);
        return $photo->store($folder, 'public');
    }

    protected function deletePhoto($photoPath)
    {
        if ($photoPath) {
            Storage::disk('public')->delete($photoPath);
        }
    }
}
