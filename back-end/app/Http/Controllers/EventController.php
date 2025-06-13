<?php

namespace App\Http\Controllers;

use App\Http\Requests\StoreEventRequest;
use App\Http\Requests\UpdateEventRequest;
use App\Models\Event;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\Storage;

class EventController extends Controller
{
    public function index(){
        $events=Event::with(['owner','category'])->latest()->get();
        return response()->json($events);
    }

    public function show($id){
        $event=Event::with(['owner','category'])->findOrFail($id);
        return response()->json($event);
    } 
    
    public function store(StoreEventRequest $requset){
     $user=Auth::user();
     $data=$requset->validated();
     if($requset->hasFile('banner_image')){
        $data['banner_image']=$requset->file('banner_image')->store('events','public');
     }

     $data['owner_id']=$user->id;
     $event=Event::create($data);
     return response()->json(['message'=>'created successfully',$event]);
    }

    public function update(UpdateEventRequest $request,$id){
        $user=Auth::user();

         $event=Event::findOrFail($id);

         $data=$request->validated();

            if ($request->hasFile('banner_image')) {

                 if ($event->photo) {

                     Storage::disk('public')->delete($event->photo);
                  }

              $data['banner_image'] = $request->file('banner_image')->store('events', 'public');
    }

              $event->update($data);
              return response()->json(['message'=>'updated successfully',$event]);
    }
      public function destroy($id){
            $user=Auth::user();
            $event=Event::findOrFail($id);
             if ($event->banner_image) {
                  Storage::disk('public')->delete($event->banner_image);
        }
    $event->delete();
     return response()->json(['message'=>'deleted successfully']);
    }
     public function showOwnerEvents(){
      $user = Auth::user();
        $events=$user->events;
        return response()->json($events);

     }
}
