<?php


namespace App\Http\Controllers;

use Exception;
use App\Http\Requests\UpdateProfileRequest;

use App\Models\User;
use App\Services\UserService;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Storage;
use Throwable;
class UserController extends Controller
{
    private $userService;

    public function __construct(UserService $userService)
    {
        $this->userService = $userService;
    }

    public function showProfile()
    {
        try {
            $response = $this->userService->show();

            return response()->json([  'message' => __('messages.profile_fetched_successfully'),
             'user' => $response], 200);
        } catch (Throwable $th) {
             return response()->json([
                'message' => __('messages.profile_fetch_failed'),
                'error' => $th->getMessage()
            ], 422);
        }
    }

    public function updateProfile(UpdateProfileRequest $request)
    {
        try {

            $user = $this->userService->update($request);
            return response()->json([
                  'message' => __('messages.profile_updated_successfully'),
                'user' => $user
            ]);
        } catch (Exception $e) {
            return response()->json([
                 'message' => __('messages.profile_update_failed'),
                'error' => 'Error updating profile: ' . $e->getMessage()
            ], 500);
        }
    }

    public function deleteAccount()
    {
        try {
            $this->userService->delete();
            return response()->json([
                    'message' => __('messages.account_deleted_successfully')
            ], 200);
        } catch (Exception $e) {
            return response()->json([
                 'message' => __('messages.account_delete_failed'),
                'error' => 'Error deleting account: ' . $e->getMessage()
            ], 500);
        }
    }
}
