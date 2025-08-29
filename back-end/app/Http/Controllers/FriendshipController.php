<?php

namespace App\Http\Controllers;
use Exception;
use Illuminate\Support\Facades\Auth;
use App\Services\FriendshipService;
use Illuminate\Http\Request;


class FriendshipController extends Controller
{     protected $friendshipService;
    public function __construct(FriendshipService $friendshipService){
        $this->friendshipService=$friendshipService;
    }

    public function index(){

      $user=Auth::id();

  
      try{  $friends=$this->friendshipService->listAllFriend($user);
        return response()->json([
              'message' => __('messages.friend_list_success'),
            'friends'=>$friends]);
   
    }catch (\Exception $e) {
            return response()->json([ 
                 'message' => __('messages.friend_list_failed'),
            'error' => $e->getMessage()], 400);
        }
}
        public function sendRequest(Request $request){
            $request->validate(['friend_id'=>'required|exists:users,id']);
            $user=Auth::id();
            try{$this->friendshipService->sendRequest($user,$request->friend_id);
                return response()->json([  'message' => __('messages.friend_request_sent')]);

            }catch (\Exception $e) {
            return response()->json([    
                'message' => __('messages.friend_request_failed'),
            'error' => $e->getMessage()], 400);
        }
        }

        public function acceptRequest($fromUserId){
            $user=Auth::id();
        
            try{$this->friendshipService->acceptRequest($user,$fromUserId);
                return response()->json([ 'message' => __('messages.friend_request_accepted')]);

            }catch (\Exception $e) {
            return response()->json([ 
                'message' => __('messages.friend_request_accept_failed'),
            'error' => $e->getMessage()], 400);
        }
    }
    public function rejectRequest($fromUserId){
        $user=Auth::id();
     
        try{$this->friendshipService->rejectRequest($user,$fromUserId);
            return response()->json(['message' => __('messages.friend_request_rejected')]);

        }catch (\Exception $e) {
            return response()->json([
                'message' => __('messages.friend_request_reject_failed'),
            'error' => $e->getMessage()], 400);
        }
    }
    public function searchUser(Request $request){
        $request->validate([
            'query'=>'required|string|min:1'
        ]);
        $authUserId=Auth::id();
        $searchQuery=$request->input('query');
         try {
        $results = $this->friendshipService->searchUsersByName($authUserId, $searchQuery);
        return response()->json([ 'message' => __('messages.user_search_success'),
        'results' => $results]);
    } catch (\Exception $e) {
        return response()->json([ 'message' => __('messages.user_search_failed'),
        'error' => $e->getMessage()], 500);
    }
    }
    public function listPendingRequests()
{
    $userId = Auth::id();

    try {
        $requests = $this->friendshipService->listPendingRequests($userId);

        return response()->json([
            'message' => __('messages.pending_requests_success'),
            'requests' => $requests,
        ]);
    } catch (\Exception $e) {
        return response()->json([
            'message' => __('messages.pending_requests_failed'),
            'error' => $e->getMessage(),
        ], 400);
    }
}
    
}