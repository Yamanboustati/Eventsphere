<?php
namespace App\Services;

use App\Models\Event;
use App\Models\Favorite;
use App\Models\Service;
use App\Models\User;
use Illuminate\Support\Facades\Auth;

class FavoriteService
{
    private function getModelClass(string $type)
    {
        return match($type) {
            'event' => Event::class,
            'service' => Service::class,
            default => null,
        };
    }

    public function addToFavorite(string $type, int $id)
    {
        /** @var User $user */
        $user = Auth::user();

        $modelClass = $this->getModelClass($type);
        if (!$modelClass) {
            throw new \InvalidArgumentException("Invalid favorite type: $type");
        }

        $item = $modelClass::findOrFail($id);

        $exists = Favorite::where('user_id', $user->id)
            ->where('favoritable_type', $modelClass)
            ->where('favoritable_id', $item->id)
            ->exists();

        if ($exists) {
            return ['message' => 'Already in favorites', 'favorited' => true];
        }

        $user->favorites()->create([
            'favoritable_id' => $item->id,
            'favoritable_type' => $modelClass,
        ]);

        return ['message' => 'Added to favorites', 'favorited' => true];
    }
      public function removeFromFavorite(string $type, int $id)
    {
        $user = Auth::user();
        $modelClass = $this->getModelClass($type);

        if (!$modelClass) {
            throw new \InvalidArgumentException("Invalid favorite type: $type");
        }

        $favorite = Favorite::where('user_id', $user->id)
            ->where('favoritable_type', $modelClass)
            ->where('favoritable_id', $id)
            ->first();

        if (!$favorite) {
            return ['message' => 'Favorite not found', 'favorited' => false];
        }

        $favorite->delete();

        return ['message' => 'Removed from favorites', 'favorited' => false];
    }

    public function listFavorites(?String $type =null)
    {  /** @var User $user */
        $user = Auth::user();
       if (!$type){
        return [
            'events' => $user->favoriteEvents(),
            'services' => $user->favoriteServices(),
        ];
    }
    elseif($type==='event'){
          return [
            'events' => $user->favoriteEvents(),
          
        ];
    }
    else {
          return [
           
            'services' => $user->favoriteServices(),
        ];
    }

}

}
