<?php

namespace App\Filament\Resources\AcountPromotionOrders\Pages;

use App\Filament\Resources\AcountPromotionOrders\AcountPromotionOrderResource;
use App\Filament\Resources\acountPromotionOrders\Widgets\PromotionOrdersOverview;
use Filament\Actions\CreateAction;
use Filament\Pages\Concerns\ExposesTableToWidgets;
use Filament\Resources\Pages\ListRecords;

class ListAcountPromotionOrders extends ListRecords
{
    use ExposesTableToWidgets;
    
    protected static string $resource = AcountPromotionOrderResource::class;

    // protected function getHeaderActions(): array
    // {
    //     return [
    //         CreateAction::make(),
    //     ];
    // }

    protected function getHeaderWidgets(): array
    {
        return [
            PromotionOrdersOverview::class,
        ];
    }
}
