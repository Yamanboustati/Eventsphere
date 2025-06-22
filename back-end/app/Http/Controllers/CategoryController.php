<?php

namespace App\Http\Controllers;
use Illuminate\Validation\ValidationException;
use App\Http\Requests\StoreCategoryRequest;
use App\Http\Requests\UpdateCategoryRequest;
use App\Models\Category;
use Illuminate\Http\Request;
use Illuminate\Validation\Rule;

class CategoryController extends Controller
{
    public function indexServicesCategorties() 
{
    $categories = Category::where('type', 'service')
        ->orderBy('name')
        ->get();

    return response()->json([
        'status' => 'success',
        'categories' => $categories
    ]);
}
public function indexEventsCategorties() 
{
    $categories = Category::where('type', 'event')
        ->orderBy('name')
        ->get();

    return response()->json([
        'status' => 'success',
        'categories' => $categories
    ]);
}
  public function index(Request $request){
    $query=Category::query();
    if ($request->has('type')){
        $requestedTypes=$request->input('type');
        $allowedTypes=['event','service'];
        if (!in_array($requestedTypes,$allowedTypes)){
           return response()->json([
                    'status' => 'error',
                    'message' => 'Invalid category type provided. Allowed types are: ' . implode(', ', $allowedTypes)
                ], 400);
            } 
            $query->where('type',$requestedTypes);
    }
    $categories=$query->orderBy('name')->get();

        return response()->json([
            'status' => 'success',
            'categories' => $categories
        ]);
    

  }
  public function store(StoreCategoryRequest $request){
    $category =Category::create($request->validated());
    return response()->json([
             'status' => 'success',
            'message' => 'Category created successfully.',
            'category' => $category
        ], 201
    );
  }
   public function show($id)
{
    $category = Category::findOrFail($id);

    return response()->json([
        'status' => 'success',
        'category' => $category
    ]);
}


public function update(UpdateCategoryRequest $request, $id)
{
    $category = Category::findOrFail($id);
    $category->update($request->validated());

    return response()->json([
        'status' => 'success',
        'message' => 'Category updated successfully.',
        'category' => $category,
    ]);
}



public function destroy($id)
{
    $category = Category::findOrFail($id);

    if ($category->events()->exists() || $category->service()->exists()) {
        return response()->json([
            'status' => 'error',
            'message' => 'Cannot delete category because it has associated events or services.'
        ], 409);
    }

    $category->delete();

    return response()->json([
        'status' => 'success',
        'message' => 'Category deleted successfully.'
    ]);
}

}
