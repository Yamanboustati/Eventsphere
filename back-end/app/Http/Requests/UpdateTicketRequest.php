<?php

namespace App\Http\Requests;

use Illuminate\Contracts\Validation\ValidationRule;
use Illuminate\Foundation\Http\FormRequest;

class UpdateTicketRequest extends FormRequest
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
             'type' => 'sometimes|string|max:100',
            'price' => 'sometimes|numeric',
            'quantity' => 'sometimes|integer|min:1',
            'available_from' => 'sometimes|date',
            'available_until' => 'sometimes|date|after_or_equal:available_from',
        ];
    }
}
