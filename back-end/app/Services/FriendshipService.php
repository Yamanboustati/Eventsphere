<?php 
namespace App\Services;

use App\Models\Friendship;
use App\Models\User;

class FriendshipService {
    public function sendRequest($userId,$friendId){


     $existingFriendship=Friendship::where(function ($query)use ($userId,$friendId){
        $query->where('user_id',$userId)
        ->where('friend_id',$friendId);
     })->orwhere(function($query)use ($userId,$friendId){
        $query->where('user_id',$friendId)
        ->where('friend_id',$userId);
     })->first();
     if ($existingFriendship) {
        throw new \Exception('Friend request already sent or already friends.');
    }
      Friendship::create([
        'user_id' => $userId,
        'friend_id' => $friendId,
        'status' => 'pending',
    ]);

    }
    public function acceptRequest($userId,$friendId){
        $friendship=Friendship::where('user_id',$friendId)
        ->where('friend_id',$userId)
        ->where('status','pending')->first();
          if (!$friendship) {
            throw new \Exception('Friend request not found.');
        }
        $friendship->status='accepted';
        $friendship->save();
    }
        public function rejectRequest($userId,$friendId){
        $friendship=Friendship::where('user_id',$friendId)
        ->where('friend_id',$userId)
        ->where('status','pending')->first();
          if (!$friendship) {
            throw new \Exception('Friend request not found.');
        }
       
        $friendship->delete();
    }
    public function listAllFriend($userId){
        $user=User::findOrFail($userId);
        $sent=$user->friends;
        $received=User::wherehas('friends',function($query)use($userId){
            $query->where('friend_id',$userId)
            ->where('status','accepted');
        })->get();
        return $sent->merge($received);
    }
}