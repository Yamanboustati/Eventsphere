<?php

namespace App\Services;

use App\Models\Category;

class CategoryService
{
    public function index($type = null)
    {
        $query = Category::query();

        if ($type) {
            $allowedTypes = ['event', 'service'];

            if (!in_array($type, $allowedTypes)) {
                return ['error' => 'Invalid category type provided. Allowed types are: ' . implode(', ', $allowedTypes)];
            }

            $query->where('type', $type);
        }

        return $query->orderBy('name')->get();
    }

    public function indexByType($type)
    {
        return Category::where('type', $type)
            ->orderBy('name')
            ->get();
    }

    public function store(array $data)
    {
        return Category::create($data);
    }

    public function show($id)
    {
        return Category::findOrFail($id);
    }

    public function update($id, array $data)
    {
        $category = Category::findOrFail($id);
        $category->update($data);
        return $category;
    }

    public function destroy($id)
    {
        $category = Category::findOrFail($id);

        if ($category->events()->exists() || $category->service()->exists()) {
            return ['error' => 'Cannot delete category because it has associated events or services.'];
        }

        $category->delete();
        return true;
    }
}
