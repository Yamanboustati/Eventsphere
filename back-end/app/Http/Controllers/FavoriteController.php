<?php

namespace App\Http\Controllers;

use App\Services\FavoriteService;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;

class FavoriteController extends Controller
{
    protected FavoriteService $favoriteService;

    public function __construct(FavoriteService $favoriteService)
    {
        $this->favoriteService = $favoriteService;
    }

  
    public function add(Request $request)
    {
        $request->validate([
            'type' => 'required|in:event,service',
            'id' => 'required|integer',
        ]);

        $result = $this->favoriteService->addToFavorite($request->type, $request->id);
        return response()->json($result);
    }

  
   
    public function remove(Request $request)
    {
        $request->validate([
            'type' => 'required|in:event,service',
            'id' => 'required|integer',
        ]);

        $result = $this->favoriteService->removeFromFavorite($request->type, $request->id);
        return response()->json($result);
    }

   
    public function index(Request $request)
    {
        $query=$request->query('type');
        $favorites = $this->favoriteService->listFavorites($query);
        return response()->json($favorites);
    }
}
