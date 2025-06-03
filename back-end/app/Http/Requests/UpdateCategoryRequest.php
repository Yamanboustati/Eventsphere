<?php

namespace App\Http\Requests;

use Illuminate\Foundation\Http\FormRequest;
use Illuminate\Validation\Rule;
    use Illuminate\Contracts\Validation\Validator;
use Illuminate\Http\Exceptions\HttpResponseException;

class UpdateCategoryRequest extends FormRequest
{
   
    public function authorize(): bool
    {
        
        return true;
    }

   
    public function rules(): array
{
    $categoryId = $this->route('id'); 
    return [
        'name' => ['required', 'string', 'max:255', Rule::unique('categories', 'name')->ignore($categoryId)],
        'type' => ['required', 'string', 'in:event,service'],
        'parent_id' => ['nullable', 'exists:categories,id', Rule::notIn([$categoryId])],
    ];
}

    
    public function messages(): array
    {
        return [
            'name.required' => 'A category name is required.',
            'name.unique' => 'This category name already exists.',
            'type.required' => 'A category type is required.',
            'type.in' => 'Category type must be either "event" or "service".',
            'parent_id.exists' => 'The selected parent category does not exist.',
            'parent_id.not_in' => 'A category cannot be its own parent.',
        ];
    }


protected function failedValidation(Validator $validator)
{
    throw new HttpResponseException(response()->json([
        'status' => 'fail',
        'errors' => $validator->errors(),
    ], 422));
}

}