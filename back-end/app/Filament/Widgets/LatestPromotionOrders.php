<?php

namespace App\Filament\Widgets;

use Filament\Tables\Table;
use Filament\Actions\Action;
use Filament\Widgets\TableWidget;
use App\Models\AccountPromotionOrder;
use Filament\Actions\BulkActionGroup;
use Filament\Support\Enums\FontWeight;
use Filament\Tables\Columns\TextColumn;
use Filament\Tables\Columns\ImageColumn;
use Filament\Tables\Columns\Layout\Grid;
use Filament\Tables\Columns\Layout\Split;
use Filament\Tables\Columns\Layout\Stack;
use Illuminate\Database\Eloquent\Builder;

class LatestPromotionOrders extends TableWidget
{
    protected static ?int $sort = 3;
    protected  int|string|array $columnSpan = '1/2';
    public function table(Table $table): Table
    {
        return $table
            ->query(fn(): Builder => AccountPromotionOrder::query())
            ->columns([
                Grid::make()
                    ->columns(1)
                    ->schema([
                        Split::make([
                            Grid::make()
                                ->columns(1)
                                ->schema([
                                    ImageColumn::make('personal_identity_card')
                                        ->disk('public')
                                        ->imageWidth(150)
                                        ->imageHeight(75)
                                        ->extraImgAttributes([
                                            'class' => 'rounded-md'
                                        ]),
                                ])->grow(false),

                            Stack::make([
                                TextColumn::make('user.name')
                                    ->icon('heroicon-m-user')
                                    ->weight(FontWeight::Bold),

                                TextColumn::make('permission')
                                    ->icon('heroicon-m-key'),

                                TextColumn::make('created_at')
                                    ->icon('heroicon-m-calendar-days')
                                    ->date(),

                                TextColumn::make('status')
                                    ->weight(FontWeight::Bold)
                                    ->badge()
                                    ->color(fn(string $state): string => match ($state) {
                                        'pending' => 'info',
                                        'rejected' => 'danger',
                                        'accepted' => 'success',
                                    })
                                    ->icon(fn(string $state): string => match ($state) {
                                        'pending' => 'heroicon-m-exclamation-triangle',
                                        'rejected' => 'heroicon-m-x-circle',
                                        'accepted' => 'heroicon-m-check-badge',
                                    })

                            ]),
                        ]),

                    ])
            ])
            ->defaultSort('id', 'desc')
            ->defaultPaginationPageOption(5)
            ->filters([
                //
            ])
            ->headerActions([
                //
            ])
            ->recordActions([
                // action button to Accept order
                Action::make('Accept')
                    ->action(function (AccountPromotionOrder $record) {
                        $record->status = 'accepted';
                        $record->save();

                        $user = $record->user()->first();
                        $permissions = $user->getAllPermissions();
                        if ($record->permission == 'service') {
                            $permissions->push('services-add');
                            $user->syncPermissions($permissions);
                        } else if ($record->permission == 'event') {
                            $permissions->push('events-add');
                            $user->syncPermissions($permissions);
                        }
                    })
                    ->hidden(fn(AccountPromotionOrder $record) => $record->status != 'pending')
                    ->button()
                    ->color('success'),

                // action button to Reject Order
                Action::make('Reject')
                    ->action(function (AccountPromotionOrder $record) {
                        $record->status = 'rejected';
                        $record->save();
                    })
                    ->hidden(fn(AccountPromotionOrder $record) => $record->status != 'pending')
                    ->button()
                    ->color('danger'),
            ])
            ->toolbarActions([
                BulkActionGroup::make([
                    //
                ]),
            ]);
    }
}
