<?php

namespace App\Http\Controllers;

use Exception;
use App\Models\Ad;
use App\Http\Requests\StoreAdRequest;
use App\Http\Requests\UpdateAdRequest;
use App\Services\AdService;

class AdController extends Controller
{
    private $adService;
    public function __construct(AdService $adService)
    {
        $this->adService = $adService;
    }
    /**
     * Display a listing of the resource.
     */
    public function index()
    {
        try {

            $ads = $this->adService->getAds();
            return response()->json([
                'message' => 'Success.',
                'data' => $ads
            ]);
        } catch (Exception $e) {
            return response()->json([
                'error' => 'Error : ' . $e->getMessage()
            ], 500);
        }
    }

    /**
     * Store a newly created resource in storage.
     */
    public function store(StoreAdRequest $request)
    {
        try {

            $ad = $this->adService->createAd($request);
            return response()->json([
                'message' => 'Ad added successfully, we will contact with you.',
                'data' => $ad
            ]);
        } catch (Exception $e) {
            return response()->json([
                'error' => 'Error Adding ad: ' . $e->getMessage()
            ], 500);
        }
    }

    /**
     * Display the specified resource.
     */
    public function show($ad)
    {
        try {

            $ad = $this->adService->getAdById($ad);
            return response()->json([
                'message' => 'Success.',
                'data' => $ad
            ]);
        } catch (Exception $e) {
            return response()->json([
                'error' => 'Error : ' . $e->getMessage()
            ], 500);
        }
    }

    /**
     * Update the specified resource in storage.
     */
    public function update(UpdateAdRequest $request, $ad)
    {
        try {

            $ad = $this->adService->updateAd($request, $ad);
            return response()->json([
                'message' => 'Ad updated successfully.',
                'data' => $ad
            ]);
        } catch (Exception $e) {
            return response()->json([
                'error' => 'Error updating ad: ' . $e->getMessage()
            ], 500);
        }
    }

    /**
     * Remove the specified resource from storage.
     */
    public function destroy($ad)
    {
        try {

            $this->adService->deleteAd($ad);
            return response()->json([
                'message' => 'Ad deleted successfully.',
                'data' => ''
            ]);
        } catch (Exception $e) {
            return response()->json([
                'error' => 'Error deleting ad: ' . $e->getMessage()
            ], 500);
        }
    }
}
