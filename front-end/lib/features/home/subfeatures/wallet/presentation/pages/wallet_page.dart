import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shimmer/shimmer.dart';
import 'package:easy_localization/easy_localization.dart';

import '../../../../../../core/components/skeleton.dart';
import '../../../../../../core/util/app_context.dart';
import '../bloc/bloc.dart';

class WalletPage extends StatefulWidget {
  const WalletPage({super.key});

  @override
  State<WalletPage> createState() => _WalletPageState();
}

class _WalletPageState extends State<WalletPage> {
  @override
  void initState() {
    super.initState();
    context.read<WalletBloc>().add(GetWallet());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(kToolbarHeight),
        child: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                context.colors.surfaceContainer,
                context.colors.onSurfaceVariant,
              ],
            ),
          ),
          child: AppBar(
            leading: IconButton(
              icon: Icon(
                Icons.arrow_back,
                color: context.colors.onSecondaryContainer,
              ),
              onPressed: () => Navigator.pop(context),
            ),
            title: Text(
              'wallet.title'.tr(),
              style: context.textTheme.titleLarge!.copyWith(
                color: context.colors.onSecondaryContainer,
              ),
            ),
          ),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.all(25),
        child: BlocBuilder<WalletBloc, WalletState>(
          builder: (ctx, state) {
            if (state is WalletLoading) {
              return Shimmer.fromColors(
                baseColor: context.colors.tertiaryContainer,
                highlightColor: context.colors.onTertiaryContainer,
                child: Skeleton(borderRadius: 20, height: 200, spacing: 0),
              );
            } else if (state is WalletSuccess) {
              return Container(
                height: 200,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  color: context.colors.tertiary,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black26,
                      offset: Offset(0, 6),
                      blurRadius: 12,
                    ),
                    BoxShadow(
                      color: Colors.black26,
                      offset: Offset(0, -6),
                      blurRadius: 12,
                    ),
                  ],
                ),
                child: Padding(
                  padding: EdgeInsets.all(15),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'wallet.title'.tr(),
                            style: context.textTheme.headlineLarge,
                          ),
                          Icon(
                            Icons.tap_and_play,
                            color: context.colors.onSecondaryContainer,
                          ),
                        ],
                      ),
                      Spacer(),
                      Row(
                        children: [
                          Text(
                            'wallet.balance'.tr(),
                            style: context.textTheme.headlineMedium,
                          ),
                          Text(
                            "${state.wallet.balance} \$",
                            style: context.textTheme.headlineSmall,
                          ),
                        ],
                      ),
                      SizedBox(height: 8),
                      Row(
                        children: [
                          Text(
                            'wallet.loyaltyPoints'.tr(),
                            style: context.textTheme.headlineMedium,
                          ),
                          Text(
                            "${state.wallet.loyaltyPoints}",
                            style: context.textTheme.headlineSmall,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              );
            } else if (state is WalletError) {
              return Container(
                height: 200,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  color: context.colors.tertiary,
                ),
                child: Center(child: Text('common.serverError'.tr())),
              );
            } else {
              return const SizedBox();
            }
          },
        ),
      ),
    );
  }
}
