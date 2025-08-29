<?php


namespace App\Http\Controllers;

use Exception;
use App\Http\Requests\UpdateProfileRequest;

use App\Models\User;
use App\Services\UserService;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Storage;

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

            return response()->json(['message' => 'Success!', 'user' => $response], 200);
        } catch (Throwable $th) {
            return response()->json(['message' => $th->getMessage()], 422);
        }
    }

    public function updateProfile(UpdateProfileRequest $request)
    {
        try {

            $user = $this->userService->update($request);
            return response()->json([
                'message' => 'Profile updated successfully.',
                'user' => $user
            ]);
        } catch (Exception $e) {
            return response()->json([
                'error' => 'Error updating profile: ' . $e->getMessage()
            ], 500);
        }
    }

    public function deleteAccount()
    {
        try {
            $this->userService->delete();
            return response()->json([
                'message' => ' Account deleted seccessfully',
            ], 200);
        } catch (Exception $e) {
            return response()->json([
                'error' => 'Error deleting account: ' . $e->getMessage()
            ], 500);
        }
    }
}
