<?php

namespace App\Http\Controllers;

use Illuminate\Support\Str;
use Illuminate\Support\Facades\Storage;
use App\Http\Requests\StoreServiceRequest;
use App\Http\Requests\UpdateServiceRequest;
use App\Models\Service;
use Illuminate\Support\Facades\Auth;
use Illuminate\Http\Request;

class ServiceController extends Controller
{
    public function index(){
        $services=Service::with(['provider','category'])->latest()->get();
        return response()->json($services);
    }
    public function indexByCategory($categoryId)
{
    $services = Service::with(['provider', 'category'])
        ->where('category_id', $categoryId)
        ->latest()
        ->get();

    return response()->json($services);
}
    public function show($id){
      $service=Service::with(['provider','category'])->findOrFail($id);
      return response()->json($service);
   }
  public function store(StoreServiceRequest $request)
{
    $user = Auth::user();



        $data = $request->validated();

        if ($request->hasFile('photo')) {
            $data['photo'] = $request->file('photo')->store('services', 'public');
        }

        $data['provider_id'] = $user->id;

        $service = Service::create($data);

        return response()->json($service, 201);
    }
    public function update(UpdateServiceRequest $request, $id)
    {

    $user=$request->user();
    $service=Service::findOrFail($id);
    $data=$request->validated();
     if ($request->hasFile('photo')) {
          if ($service->photo) {
                Storage::disk('public')->delete($service->photo);
            }

        $data['photo'] = $request->file('photo')->store('services', 'public');
    }
    $service->update($data);
    return response()->json(['message'=>' the service updated seccessfully',
    'servive'=>$service]);
}
     public function destroy(Request $request,$id ){
    $user=$request->user();
    $service=Service::findOrFail($id);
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
      
    return response()->json(['message'=>'deleted seccessfully']);

     }
     public function showProviderServices(Request $request){
        $user=$request->user();
        $services=$user->services;
        return response()->json($services);
    }
}
