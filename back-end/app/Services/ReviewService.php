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
public function canUserReply(string $type, int $id, int $userId): bool
{
    if ($type === 'service') {
        $service = Service::findOrFail($id);
        return $service->provider_id === $userId;
    }

    if ($type === 'event') {
        $event = Event::findOrFail($id);
        return $event->owner_id === $userId;
    }

    return false;
}

public function addReply(string $type, int $id, int $reviewId, int $userId, string $comment)
{
    if (!$this->canUserReply($type, $id, $userId)) {
        throw new \Exception("User is not authorized to reply on this {$type}.");
    }

    $model = $this->getmodel($type, $id);

   
    $parentReview = $model->reviews()->where('id', $reviewId)->firstOrFail();

    $reply = new Review([
        'user_id' => $userId,
        'comment' => $comment,
        'rating' => null, 
        'parent_id' => $parentReview->id,
         'reviewable_type' => $parentReview->reviewable_type,
    'reviewable_id' => $parentReview->reviewable_id,
    ]);

     $model->reviews()->save($reply);

    return $reply;
} 
public function getReplies(int $reviewId)
{
    $review = Review::with('replies.user')->findOrFail($reviewId);

    return $review->replies()->whereNotNull('comment')->latest()->get();
}
public function editReply(int $replyId, int $userId, string $newComment)
{
    $reply = Review::where('id', $replyId)
                   ->where('user_id', $userId)
                   ->whereNotNull('parent_id') 
                   ->firstOrFail();

    $reply->comment = $newComment;
    $reply->save();

    return $reply;
}
public function deleteReply(int $replyId, int $userId)
{
    $reply = Review::where('id', $replyId)
                   ->where('user_id', $userId)
                   ->whereNotNull('parent_id')  
                   ->firstOrFail();

    $reply->delete();

    return true;
}

  
}