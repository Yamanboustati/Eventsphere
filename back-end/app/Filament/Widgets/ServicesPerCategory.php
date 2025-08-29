<?php

namespace App\Filament\Widgets;

use App\Models\Service;
use App\Models\Category;
use Filament\Widgets\ChartWidget;

class ServicesPerCategory extends ChartWidget
{
    protected ?string $heading = 'Services Per Category';

    protected function getData(): array
    {
        $services = Service::selectRaw('category_id as category, COUNT(*) as count')
            ->groupBy('category')
            ->pluck('count', 'category');

        $categories = collect([]);

        foreach ($services->keys() as $category_id) {
            $category = Category::where('id', $category_id)->pluck('name');
            $categories->push($category);
        }
        return [
            'datasets' => [
                [
                    'label' => 'Services',
                    'data' => $services->values()->toArray(),
                    'borderColor' => '#9688c0',
                    'backgroundColor' => '#c8b6ff',
                    'fill' => false,
                ],
            ],
            'labels' => $categories->toArray(),
        ];
    }

    protected function getType(): string
    {
        return 'bar';
    }
}
