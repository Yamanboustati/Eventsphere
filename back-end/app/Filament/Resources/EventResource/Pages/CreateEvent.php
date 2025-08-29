<?php

namespace App\Filament\Resources\EventResource\Pages;

use App\Filament\Resources\EventResource;
use Filament\Actions;
use Filament\Resources\Pages\CreateRecord;

class CreateEvent extends CreateRecord
{
    protected static string $resource = EventResource::class;

    protected function getCreatedNotificationTitle(): ?string
    {
        return 'Event created.';
    }

    protected function getSavedNotificationTitle(): ?string
    {
        return 'Event updated.';
    }
}
