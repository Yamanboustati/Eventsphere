<?php

namespace App\Http\Requests;

use Illuminate\Foundation\Http\FormRequest;

class StoreCategoryRequest extends FormRequest
{
    
    public function authorize(): bool
    {
     
        return true;
    }

 
    public function rules(): array
    {
        return [
            'name' => ['required', 'string', 'max:255', 'unique:categories,name'],
            'type' => ['required', 'string', 'in:event,service'], 
            'parent_id' => ['nullable', 'exists:categories,id'], 
        ];
    }

    /**
     * Get the error messages for the defined validation rules.
     *
     * @return array<string, string>
     */
    public function messages(): array
    {
        return [
            'name.required' => 'A category name is required.',
            'name.unique' => 'This category name already exists.',
            'type.required' => 'A category type is required.',
            'type.in' => 'Category type must be either "event" or "service".',
            'parent_id.exists' => 'The selected parent category does not exist.',
        ];
    }
}