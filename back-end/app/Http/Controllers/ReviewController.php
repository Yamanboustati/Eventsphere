<?php

namespace App\Http\Controllers;

use App\Models\Booking;
use App\Models\Event;
use App\Models\Invitation;
use App\Models\Order;
use App\Services\ReviewService;
use Illuminate\Http\Request;

class ReviewController extends Controller
{
    protected ReviewService $reviewService;

    public function __construct(ReviewService $reviewService)
    {
        $this->reviewService = $reviewService;
    }
public function store(Request $request)
{
    $validated = $request->validate([
        'reviewable_type' => 'required|string|in:service,event',
        'reviewable_id' => 'required|integer',
        'rating' => 'nullable|integer|min:1|max:5',
        'comment' => 'nullable|string|max:1000',
    ]);

    if (!isset($validated['rating']) && !isset($validated['comment'])) {
        return response()->json(['message' => 'You must provide rating or comment'], 422);
    }

    try {
        $review = $this->reviewService->saveReview(
            $validated['reviewable_type'],
            $validated['reviewable_id'],
            $request->user()->id,
            $validated
        );
    } catch (\Exception $e) {
        return response()->json(['message' => $e->getMessage()], 403);
    }

    return response()->json(['message' => 'Review saved successfully.', 'review' => $review]);
}
    public function delete(Request $request)
{
    $validated = $request->validate([
        'reviewable_type' => 'required|string|in:service,event',
        'reviewable_id' => 'required|integer',
        'target' => 'required|string|in:rating,comment',
    ]);

    $review = $this->reviewService->deletePart(
        $validated['reviewable_type'],
        $validated['reviewable_id'],
        $request->user()->id,
        $validated['target']
    );

    return response()->json([
        'message' => ucfirst($validated['target']) . ' deleted successfully.',
        'review' => $review,
    ]);
}
public function index(Request $request)
{
    $validated = $request->validate([
        'reviewable_type' => 'nullable|string|in:service,event',
        'reviewable_id' => 'nullable|integer',
    ]);

    $comments = $this->reviewService->getComments(
        $validated['reviewable_type'] ?? null,
        $validated['reviewable_id'] ?? null
    );

    return response()->json(['comments' => $comments]);
}

}
