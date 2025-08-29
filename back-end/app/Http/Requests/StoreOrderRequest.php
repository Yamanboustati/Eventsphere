<?php

namespace App\Http\Requests;

use Illuminate\Contracts\Validation\ValidationRule;
use Illuminate\Foundation\Http\FormRequest;

class StoreOrderRequest extends FormRequest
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
          
    'event_id' => 'required|exists:events,id',
    'service_id' => 'required|exists:services,id',
    'products' => 'required|array',
    'products.*.id' => 'required|exists:products,id',
    'products.*.quantity' => 'nullable|integer|min:1',

  
        ];
    }
}
