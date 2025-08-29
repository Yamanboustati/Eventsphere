<?php

namespace App\Filament\Resources\AcountPromotionOrders;

use BackedEnum;
use Filament\Tables\Table;
use Filament\Actions\Action;
use Filament\Schemas\Schema;
use Filament\Resources\Resource;
use Filament\Support\Icons\Heroicon;
use App\Models\AccountPromotionOrder;
use Filament\Support\Enums\Alignment;
use Filament\Support\Enums\FontWeight;
use Filament\Tables\Columns\IconColumn;
use Filament\Tables\Columns\TextColumn;
use Filament\Tables\Columns\ImageColumn;
use Filament\Tables\Columns\Layout\Grid;
use Filament\Schemas\Components\Tabs\Tab;
use Filament\Tables\Columns\Layout\Split;
use Filament\Tables\Columns\Layout\Stack;
use App\Filament\Resources\AcountPromotionOrders\Pages\EditAcountPromotionOrder;
use App\Filament\Resources\AcountPromotionOrders\Pages\ListAcountPromotionOrders;
use App\Filament\Resources\acountPromotionOrders\Widgets\PromotionOrdersOverview;
use App\Filament\Resources\AcountPromotionOrders\Pages\CreateAcountPromotionOrder;
use App\Filament\Resources\AcountPromotionOrders\Schemas\AcountPromotionOrderForm;
use App\Filament\Resources\AcountPromotionOrders\Tables\AcountPromotionOrdersTable;

class AcountPromotionOrderResource extends Resource
{
    protected static ?string $model = AccountPromotionOrder::class;

    protected static string|BackedEnum|null $navigationIcon = Heroicon::OutlinedLockClosed;

    protected static ?string $recordTitleAttribute = 'AccountPromotionOrder';

    public static function form(Schema $schema): Schema
    {
        return AcountPromotionOrderForm::configure($schema);
    }

    public static function table(Table $table): Table
    {
        return $table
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
                                        ->imageWidth(200)
                                        ->imageHeight(100)
                                        ->extraImgAttributes([
                                            'class' => 'rounded-md'
                                        ]),
                                ])->grow(false),

                            Stack::make([
                                TextColumn::make('user.name')
                                    ->icon('heroicon-m-user')
                                    ->weight(FontWeight::Bold),

                                TextColumn::make('permission')
                                    ->icon('heroicon-m-key')
                                    ->searchable(),

                                TextColumn::make('created_at')
                                    ->icon('heroicon-m-calendar-days')
                                    ->date()
                                    ->sortable()
                                    ->toggleable(isToggledHiddenByDefault: true),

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
                // ->defaultGroup('status')

            ])
            ->contentGrid([
                'md' => 2,
                'xl' => 3
            ])
            ->defaultSort('id', 'desc')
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
            ]);
    }

    public static function getRelations(): array
    {
        return [
            //
        ];
    }

    public static function getPages(): array
    {
        return [
            'index' => ListAcountPromotionOrders::route('/'),
            'create' => CreateAcountPromotionOrder::route('/create'),
            'edit' => EditAcountPromotionOrder::route('/{record}/edit'),
        ];
    }

    public function getTabs(): array
    {
        return [
            'all' => Tab::make('All orders'),
            'accepted' => Tab::make('Accepted orders')
                ->modifyQueryUsing(fn(Builder $query) => $query->where('status', 'accepted')),
            'rejected' => Tab::make('Rejected orders')
                ->modifyQueryUsing(fn(Builder $query) => $query->where('status', 'rejected')),
        ];
    }

    // public static function getWidgets(): array
    // {
    //     return [
    //         // PromotionOrdersOverview::class,
    //     ];
    // }
}
