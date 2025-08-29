<?php

namespace App\Filament\Resources\Widgets;

use App\Models\User;
use Filament\Widgets\StatsOverviewWidget as BaseWidget;
use Filament\Widgets\StatsOverviewWidget\Stat;

class UserStats extends BaseWidget
{
    protected ?string $heading = 'Users';
    protected static ?int $sort = 1;
    protected ?string $description = 'An overview of Users Count.';


    protected function getStats(): array
    {
        $userCount = User::count();
        $eventOwnersCount = User::permission('events-add')->count();
        $serviceProvidersCount = User::permission('services-add')->count();
        return [
            Stat::make('Total Users', $userCount)
                ->icon('heroicon-m-users')
                ->chart([$userCount * 0, $userCount * -0.10, $userCount * 0.15, $userCount * -0.2, $userCount * 0.25, $userCount * -0.5, $userCount * 1])
                ->color('primary'),
            Stat::make('Events Owners', $eventOwnersCount)
                ->icon('heroicon-m-calendar-days')
                ->chart([$eventOwnersCount * 0, $eventOwnersCount * -0.10, $eventOwnersCount * 0.15, $eventOwnersCount * -0.2, $eventOwnersCount * 0.25, $eventOwnersCount * -0.5, $eventOwnersCount * 1])
                ->color('warning'),
            Stat::make('Services Providers', $serviceProvidersCount)
                ->icon('heroicon-o-briefcase')
                ->chart([$serviceProvidersCount * 0, $serviceProvidersCount * -0.10, $serviceProvidersCount * 0.15, $serviceProvidersCount * -0.2, $serviceProvidersCount * 0.25, $serviceProvidersCount * -0.5, $serviceProvidersCount * 1])
                ->color('info')
        ];
    }
}
