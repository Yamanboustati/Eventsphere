<?php

namespace App\Http\Controllers;

use App\Http\Requests\StoreCategoryRequest;
use App\Http\Requests\UpdateCategoryRequest;
use App\Services\CategoryService;
use Illuminate\Http\Request;

class CategoryController extends Controller
{
    protected $categoryService;

    public function __construct(CategoryService $categoryService)
    {
        $this->categoryService = $categoryService;
    }

    public function indexServicesCategorties()
    {
        $categories = $this->categoryService->indexByType('service');

        return response()->json([
              'message' => __('messages.service_categories_retrieved'),
            'status' => 'success',
            'categories' => $categories
        ]);
    }

    public function indexEventsCategorties()
    {
        $categories = $this->categoryService->indexByType('event');

        return response()->json([
            'message' => __('messages.event_categories_retrieved'),
            'status' => 'success',
            'categories' => $categories
        ]);
    }

    public function index(Request $request)
    {
        $type = $request->input('type');
        $result = $this->categoryService->index($type);

        if (isset($result['error'])) {
            return response()->json([
                'status' => 'error',
                  'message' => __('messages.category_list_failed') . ': ' . $result['error']
            ], 400);
        }

        return response()->json([
            'status' => 'success',
            'message' => __('messages.category_list_success'),
            'categories' => $result
        ]);
    }

    public function store(StoreCategoryRequest $request)
    {
        $category = $this->categoryService->store($request->validated());

        return response()->json([
            'status' => 'success',
             'message' => __('messages.category_created_successfully'),
            'category' => $category
        ], 201);
    }

    public function show($id)
    {
        $category = $this->categoryService->show($id);

        return response()->json([
            'status' => 'success',
             'message' => __('messages.category_retrieved_successfully'),
            'category' => $category
        ]);
    }

    public function update(UpdateCategoryRequest $request, $id)
    {
        $category = $this->categoryService->update($id, $request->validated());

        return response()->json([
            'status' => 'success',
            'message' => __('messages.category_updated_successfully'),
            'category' => $category,
        ]);
    }

    public function destroy($id)
    {
        $result = $this->categoryService->destroy($id);

        if (is_array($result) && isset($result['error'])) {
            return response()->json([
                'status' => 'error',
                 'message' => __('messages.category_deletion_failed') . ': ' . $result['error']
            ], 409);
        }

        return response()->json([
            'status' => 'success',
          'message' => __('messages.category_deleted_successfully')
        ]);
    }
} 
