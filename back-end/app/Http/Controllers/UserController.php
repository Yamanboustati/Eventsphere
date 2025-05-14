<?php


namespace App\Http\Controllers;


use App\Models\User;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Storage;
class UserController extends Controller
{
    //
    public function showprofile(Request $request){
        return response()->json([
            'user'=>$request->user()
       ] );
    }

    public function updateProfile(Request $request)
    {
        try {
            $user = $request->user();
            
            $request->validate([
                'first_name' => 'sometimes|required|string',
                'last_name' => 'sometimes|required|string',
                'location' => 'nullable|string',
                'phone_number' => 'nullable|string|unique:users,phone_number,' . $user->id,
                'profile_photo' => 'nullable|image|mimes:jpeg,png,jpg,gif,svg|max:2048',
            ]);

            
            if ($request->hasFile('profile_photo')) {
                if ($user->profile_photo) {
                    Storage::disk('public')->delete($user->profile_photo);
                }

                $user->profile_photo = $request->file('profile_photo')->store('profile_photos', 'public');
            }

       
            $user->first_name = $request->first_name ?? $user->first_name;
            $user->last_name = $request->last_name ?? $user->last_name;
            $user->location = $request->location ?? $user->location;
            $user->phone_number = $request->phone_number ?? $user->phone_number;

            $user->save();

            return response()->json([
                'message' => 'Profile updated successfully.',
                'user' => $user
            ]);
        } catch (\Exception $e) {
            return response()->json([
                'error' => 'Error updating profile: ' . $e->getMessage()
            ], 500);
        }
    }

    public function deleteaccount(Request $request){
      try {  $user=$request->user();
        if ($user->profile_photo){
            Storage::disk('public')->delete($user->profile_photo);
        }
        $user->tokens()->delete();
        $user->delete();
        return response()->json([
            'message'=>' Account deleted seccessfully .' ,

        ]);
    }catch (\Exception $e) {
        return response()->json([
            'error' => 'Error deleting account: ' . $e->getMessage()
        ], 500);
    }
}
}