<?php

namespace App\Filament\Resources\AcountPromotionOrders\Pages;

use App\Filament\Resources\AcountPromotionOrders\AcountPromotionOrderResource;
use Filament\Actions\DeleteAction;
use Filament\Resources\Pages\EditRecord;

class EditAcountPromotionOrder extends EditRecord
{
    protected static string $resource = AcountPromotionOrderResource::class;

    protected function getHeaderActions(): array
    {
        return [
            DeleteAction::make(),
        ];
    }
}
