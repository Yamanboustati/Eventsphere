<?php

namespace App\Filament\Widgets;

use App\Models\Event;
use Filament\Widgets\ChartWidget;

class EventsPerMonth extends ChartWidget
{
    protected ?string $heading = 'Events Per Month';
    protected static ?int $sort = 2;

    protected function getData(): array
    {
        $publicEvents = Event::selectRaw('MONTHNAME(start_datetime) as month, COUNT(*) as count')
            ->where('type', 'public')
            ->groupBy('month')
            ->orderByRaw('MIN(created_at)')
            ->pluck('count', 'month');

        $privateEvents = Event::selectRaw('MONTHNAME(start_datetime) as month, COUNT(*) as count')
            ->where('type', 'private')
            ->groupBy('month')
            ->orderByRaw('MIN(created_at)')
            ->pluck('count', 'month');

        $months = collect([
            'January',
            'February',
            'March',
            'April',
            'May',
            'June',
            'July',
            'August',
            'September',
            'October',
            'November',
            'December'
        ]);

        $publicData  = $months->map(fn($m) => $publicEvents[$m] ?? 0);
        $privateData = $months->map(fn($m) => $privateEvents[$m] ?? 0);

        return [

            'datasets' => [
                [
                    'label' => 'Public Events',
                    'data' => $publicData,
                    'borderColor' => '#05A5B3',
                    'backgroundColor' => '#C1E9EC',
                    'fill' => false,
                ],
                [
                    'label' => 'Private Events',
                    'data' => $privateData,
                    'borderColor' => '#FFD93D',
                    'backgroundColor' => '#FFEC9E',
                    'fill' => false,
                ],
            ],
            'labels' => $months->toArray(),
        ];
    }

    protected function getType(): string
    {
        return 'line';
    }
}
