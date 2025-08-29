<?php

namespace App\Http\Requests;

use Illuminate\Contracts\Validation\ValidationRule;
use Illuminate\Foundation\Http\FormRequest;

class UpdateEventRequest extends FormRequest
{
    /**
     * Determine if the user is authorized to make this request.
     */
    public function authorize(): bool
    {
        return true;
    }

    /**
     * Get the validation rules that apply to the request.
     *
     * @return array<string, ValidationRule|array<mixed>|string>
     */
    public function rules(): array
    {
        return [
       'category_id'=>'sometimes|exists:categories,id',
        'title'=>'nullable|string|max:255',
        'description'=>'nullable|string',
        'start_datetime'=>'nullable|date',
        'end_datetime'=>'nullable|date|after_or_equal:start_datetime',
        'banner_image'=>'nullable|image|max:2048',
        'capacity'=>'nullable|integer',
        'is_charity'=>'boolean',
        'status'=>'string|in:active,close',
        'type'=>'sometimes|string|in:public,private',
        'longitude' => 'nullable|numeric|between:-180,180',
        'latitude' => 'nullable|numeric|between:-90,90',
        ];
    }
}
