<?php

namespace App\Services;

use App\Models\Ad;
use App\Models\Event;
use App\Models\Service;
use Illuminate\Support\Facades\Auth;

class AdService
{
    public  function  getAds()
    {
        $ads = Ad::all();
        return $ads;
    }
    public  function  createAd($request){
        if($request->advertisable_type == 'event'){
            $adable = Event::find($request->advertisable_id);
        } elseif ($request->advertisable_type == 'service') {
            $adable = Service::find($request->advertisable_id);
        }
        if($request->hasFile('image')){
            $ad_image = $request->file('image')->store('ad_images', 'public');
        }
        $ad = $adable->ads()->create([
            'title'=>$request->title,
            'description'=>$request->description,
            'image'=>$ad_image ?? null,
        ]);

        return $ad;

    }
    public  function  getAdById($id)
    {
    return $ad = Ad::find($id);
    }

    public  function  deleteAd($id){
        $ad = Ad::find($id);
        $ad->delete();
    }

    public  function  updateAd($request, $ad){
        $ad = Ad::find($ad);
        if($request->hasFile('image')){
            $ad_image = $request->file('image')->store('ad_images', 'public');
        }
        $ad->update([
            'title'=>$request->title,
            'description'=>$request->description,
            'image'=>$ad_image ?? $ad->image,
        ]);
        $ad->save();

        return $ad;
    }

}
