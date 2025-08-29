<?php

namespace App\Http\Requests;

use Illuminate\Contracts\Validation\ValidationRule;
use Illuminate\Foundation\Http\FormRequest;

class StoreEventRequest extends FormRequest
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
        'category_id'=>'required|exists:categories,id',
        'title'=>'required|string|max:255',
        'description'=>'nullable|string',
        'start_datetime'=>'required|date',
        'end_datetime'=>'required|date|after_or_equal:start_datetime',
        'banner_image'=>'nullable|image|max:2048',
        'capacity'=>'nullable|integer',
        'is_charity'=>'boolean',
        'status'=>'string|in:active,close',
        'type'=>'required|string|in:public,private',
        'longitude' => 'nullable|numeric|between:-180,180',
        'latitude' => 'nullable|numeric|between:-90,90',
        ];
    }
}
