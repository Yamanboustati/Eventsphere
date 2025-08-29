<?php

namespace App\Filament\Resources\acountPromotionOrders\Widgets;

use Filament\Widgets\Widget;
use Filament\Widgets\StatsOverviewWidget\Stat;
use Filament\Widgets\Concerns\InteractsWithPageTable;
use App\Filament\Resources\AcountPromotionOrders\Pages\ListAcountPromotionOrders;
use App\Models\AccountPromotionOrder;

class PromotionOrdersOverview extends Widget
{
    use InteractsWithPageTable;

    protected string $view = 'filament.resources.acount-promotion-orders.widgets.promotion-orders-overview';
    public ?Model $record = null;


    protected function getTablePage()
    {
        return ListAcountPromotionOrders::class;
    }

    protected function getStats(): array
    {
        return [
            Stat::make('Total Promotion-Orders', AccountPromotionOrder::count()),
        ];
    }
}
