<?php

namespace App\Http\Controllers;

use App\Http\Requests\StoreProductRequest;
use App\Http\Requests\UpdateProductRequest;
use App\Services\ProductService;
use Illuminate\Http\Request;

class ProductController extends Controller
{
    protected $productService;

    public function __construct(ProductService $productService)
    {
        $this->productService = $productService;
    }

    public function index($serviceId)
    {
        $products = $this->productService->getProductsByServiceId($serviceId);
        return response()->json(   ['message' => __('messages.products_listed_successfully'),
       'products'=> $products]);
    }

    public function show($serviceId, $productId)
    {
        $product = $this->productService->getProduct($serviceId, $productId);
        return response()->json(['message' => __('messages.product_details'),
      'product'=>  $product]);
    }

    public function store(StoreProductRequest $request, $serviceId)
    {
        $data = $request->validated();

        if ($request->hasFile('photo')) {
            $data['photo'] = $request->file('photo');
        }

        $product = $this->productService->createProduct($serviceId, $data);

        return response()->json( ['message' => __('messages.product_created_successfully'),
     'product'=>   $product], 201);
    }

    public function update(UpdateProductRequest $request, $serviceId, $productId)
    {
        $data = $request->validated();

        if ($request->hasFile('photo')) {
            $data['photo'] = $request->file('photo');
        }

        $product = $this->productService->updateProduct($serviceId, $productId, $data);

        return response()->json([
               'message' => __('messages.product_updated_successfully'),
            'product' => $product,
        ]);
    }

    public function destroy($serviceId, $productId)
    {
        $this->productService->deleteProduct($serviceId, $productId);

        return response()->json([  'message' => __('messages.product_deleted_successfully')]);
    }
}
