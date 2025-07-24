<?php

namespace App\Services;

use App\Models\Booking;
use App\Models\Event;
use App\Models\Invitation;
use App\Models\Order;
use App\Models\Review;
use App\Models\Service;
use Illuminate\Database\Eloquent\Model;
use Stringable;
use Illuminate\Support\Str;
class ReviewService{
   public function getmodel(string $type , int $id){
    return match(Str::lower($type)){
      'service'=>Service::findOrFail($id),
      'event'=>Event::findOrFail($id),
      default => throw new \InvalidArgumentException('Invalid type'),

    };
   }
public function saveReview(string $type, int $id, int $userId, array $data)
{    if (!$this->canUserReview($type, $id, $userId)) {
            throw new \Exception("User is not authorized to review this {$type}.");
        }

    $model = $this->getmodel($type, $id);
    $review = $model->reviews()->firstOrNew(['user_id' => $userId]);

    if (isset($data['rating'])) {
        $review->rating = $data['rating'];
    }

    if (isset($data['comment'])) {
        $review->comment = $data['comment'];
    }

    $review->save();
    return $review;
}
  public function deletePart(string $type,int $id, int $userId, string $target){
    $model=$this->getmodel($type,$id);
    $review=$model->reviews()->where('user_id',$userId)->first();
    if(!$review){
        throw new \Exception('Review not found.');
    }
    if ($target==='rating'){
      if($review->rating===null){
         throw new \Exception('No Rating To Delete.');
      }
      $review->rating=null;
    }
    else if ($target==='comment'){
      if ($review->comment===null){
         throw new \Exception('No Comment To Delete.');
      } $review->comment=null;
    }
    else{
      throw new \InvalidArgumentException('Invalid delete target.');
    }
    if (is_null($review->comment)&&is_null($review->rating)){
      $review->delete();
      return null ;
    } else {
        $review->save();
        return $review;
    }
  }
  public function getComments(?string $type=null,?int $id=null){
    $query=Review::query()->whereNotNull('comment');
    if ($type && $id){
      $model=$this->getmodel($type,$id);
       $query->where('reviewable_type', get_class($model))
              ->where('reviewable_id', $model->id);
    }

    return $query->with('user')->latest()->get();


    }
    public function canUserReview(string $type,int $id , int $userId){
    if ($type==='service'){
        return Order::where('service_id',$id)
        ->where('owner_id',$userId)
        ->where('status','accepted')
        ->exists();
    }
    if ($type==='event'){
        $event=Event::findOrFail($id);
       if ($event->type==='public'){
        return Booking::where('event_id',$id)
        ->where('user_id',$userId)
        ->where('status','confirmed')
        ->exists();
       }
       else {
        return Invitation::where('event_id',$id)
        ->where('guest_id',$userId)
        ->where('status','accepted')
        ->exists();
       }
    } return false;
}
  
}