<?php

namespace App\Filament\Widgets;

use App\Models\Event;
use Filament\Tables\Table;
use Filament\Widgets\TableWidget;
use Filament\Actions\BulkActionGroup;
use Filament\Support\Enums\Alignment;
use Filament\Tables\Columns\TextColumn;
use Filament\Tables\Columns\ImageColumn;
use Filament\Tables\Columns\Layout\Grid;
use Filament\Tables\Columns\Layout\Split;
use Filament\Tables\Columns\Layout\Stack;
use Illuminate\Database\Eloquent\Builder;

class UpcomingEvents extends TableWidget
{
    protected static ?int $sort = 4;
    protected  int|string|array $columnSpan = '1/4';

    public function table(Table $table): Table
    {
        return $table
            ->query(
                Event::query()
                    ->whereDate('start_datetime', '>=', now()) // only future events
                    ->orderBy('start_datetime', 'asc') // soonest first
            )
            ->columns([
                Grid::make()
                    ->columns(1)
                    ->schema([
                        Split::make([
                            ImageColumn::make('banner_image')
                                ->disk('public')
                                ->imageWidth(300)
                                ->imageHeight(100)
                                ->extraImgAttributes([
                                    'class' => 'rounded-lg'
                                ])
                                ->grow(false),
                            Stack::make([
                                TextColumn::make('title')
                                    ->icon('heroicon-o-pencil'),
                                TextColumn::make('capacity')
                                    ->icon('heroicon-m-user-group'),
                                TextColumn::make('start_datetime')
                                    ->date()
                                    ->icon('heroicon-m-calendar-days'),
                                TextColumn::make('start_datetime')
                                    ->time()
                                    ->icon('heroicon-o-clock'),
                                TextColumn::make('category.name')
                                    ->icon('heroicon-m-tag')
                                    ->badge(),
                            ])
                                ->alignment(Alignment::Center)
                                ->grow(false)

                        ]),


                    ])

            ])
            ->contentGrid([
                'md' => 2,
                'xl' => 1
            ])
            ->defaultPaginationPageOption(5)
            ->defaultSort('start_datetime', 'asc')
            ->filters([
                //
            ])
            ->headerActions([
                //
            ])
            ->recordActions([
                //
            ])
            ->toolbarActions([
                BulkActionGroup::make([
                    //
                ]),
            ]);
    }
}
