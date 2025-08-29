<?php

namespace App\Filament\Pages;

use Filament\Pages\Page;
use App\Filament\Widgets\EventsPerMonth;
use App\Filament\Resources\Widgets\UserStats;
use App\Filament\Widgets\LatestPromotionOrders;
use App\Filament\Widgets\ServicesPerCategory;
use App\Filament\Widgets\UpcomingEvents;

class Dashboard extends Page
{
    protected static string | \BackedEnum | null $navigationIcon = 'heroicon-o-document-text';

    protected string $view = 'filament.pages.dashboard';

    protected function getHeaderWidgets(): array
    {
        return [
            UserStats::class,
            EventsPerMonth::class,
            ServicesPerCategory::class,
            LatestPromotionOrders::class,
            UpcomingEvents::class
        ];
    }
}
