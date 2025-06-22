<?php

namespace App\Http\Controllers;
use Illuminate\Support\Str;
use App\Http\Requests\StoreProductRequest;
use App\Http\Requests\UpdateProductRequest;
use App\Models\Product;
use App\Models\Service;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Storage;

class ProductController extends Controller
{
    public function index($id){
        $service=Service::findOrFail($id);
        return response()->json($service->products);
    }

    public function show($serviceId,$productId){
       $product = Product::where('service_id', $serviceId)->findOrFail($productId);
       
        return response()->json($product);
    }

    public function store(StoreProductRequest $request ,$id){

     $service=Service::findOrFail($id);

     $data=$request->validated();
     if ($request->hasFile('photo')){
      $servicename=Str::slug($service->name);
      $data['photo']=$request->file('photo')->store("product/$servicename",'public');

     }
     $product=$service->products()->create($data);
     return response()->json($product,201);

    }
    public function update(UpdateProductRequest $request ,$serviceId,$productId){

        $service=Service::findOrFail($serviceId);

        $product=Product::findOrFail($productId);
          $data=$request->validated();

         if ($request->hasFile('photo')){
                if ($product->photo) {
                Storage::disk('public')->delete($product->photo);
            }

                 $servicename=Str::slug($service->name);

                 $data['photo']=$request->file('photo')->store("product/$servicename",'public');
  
         }
      
        
           $product->update($data);

           return response()->json(['message'=>'the product updated seccessfully',
          'product'=> $product]);
    }

    public function destroy($serviceId,$productId){

        $product = Product::where('service_id', $serviceId)->findOrFail($productId);
            if ($product->photo) {
                
            Storage::disk('public')->delete($product->photo);
        }
        $product->delete();
      
        return response()->json('the product deleted seccessfully');}


}
