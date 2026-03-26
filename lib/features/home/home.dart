import 'dart:developer';
import 'dart:io';

import 'package:animation_wrappers/animation_wrappers.dart';
import 'package:fantacy11/FantasyVM/UpcomingMatchVM.dart';
import 'package:fantacy11/app_config/colors.dart';
import 'package:fantacy11/app_config/shimmer.dart';
import 'package:fantacy11/app_config/styles.dart';
import 'package:fantacy11/features/home/contests.dart';
import 'package:fantacy11/features/match/ui/apimatchcard.dart';
import 'package:fantacy11/features/match/ui/match_list.dart';
import 'package:fantacy11/features/my_matches/match_live.dart';
import 'package:fantacy11/features/responsive_widget.dart';
import 'package:fantacy11/generated/l10n.dart';
import 'package:fantacy11/predictFlow/Reusable_Widgets/BondingNavigator.dart';
import 'package:fantacy11/routes/routes.dart';
import 'package:flutter/material.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:provider/provider.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  HomeState createState() => HomeState();
}

class HomeState extends State<Home> {
  @override
  void initState() {
    super.initState();
    // Fetch after first frame so context is ready
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<MatchViewModel>().fetchUpcoming();
    });
  }

  static const AdRequest request = AdRequest(
    keywords: <String>['foo', 'bar'],
    contentUrl: 'http://foo.com/bar.html',
    nonPersonalizedAds: true,
  );

  BannerAd? _anchoredBanner;
  bool _loadingAnchoredBanner = false;

  Future<void> _createAnchoredBanner(BuildContext context) async {
    final AnchoredAdaptiveBannerAdSize? size =
    await AdSize.getAnchoredAdaptiveBannerAdSize(
      Orientation.portrait,
      MediaQuery.of(context).size.width.truncate(),
    );

    if (size == null) {
      return;
    }

    final BannerAd banner = BannerAd(
      size: size,
      request: request,
      adUnitId: Platform.isAndroid
          ? 'ca-app-pub-3940256099942544/6300978111'
          : 'ca-app-pub-3940256099942544/2934735716',
      listener: BannerAdListener(
        onAdLoaded: (Ad ad) {
          setState(() {
            _anchoredBanner = ad as BannerAd?;
          });
        },
        onAdFailedToLoad: (Ad ad, LoadAdError error) {
          ad.dispose();
        },
        onAdOpened: (Ad ad) => log('$BannerAd onAdOpened.'),
        onAdClosed: (Ad ad) => log('$BannerAd onAdClosed.'),
      ),
    );
    return banner.load();
  }

  @override
  void dispose() {
    super.dispose();
    _anchoredBanner?.dispose();
  }


  @override
  Widget build(BuildContext context) {
    var theme = Theme.of(context);
    var locale = S.of(context);

    return Builder(
        builder: (BuildContext context) {
      if (!_loadingAnchoredBanner) {
        _loadingAnchoredBanner = true;
        if (ResponsiveWidget.isSmallScreen(context)) {
          _createAnchoredBanner(context);
        }
      }
      return Stack(
      children: [
        ClipRRect(
          borderRadius: const BorderRadius.vertical(bottom: Radius.circular(30)),
          child: Image.asset(
            'assets/img_header.png',
            height: 172,
            width: double.infinity,
            fit: BoxFit.fill,
          ),
        ),
        Scaffold(
          backgroundColor: Colors.transparent,
          appBar: AppBar(
            backgroundColor: Colors.transparent,
            title: Image.asset('assets/images/unowhite.png'),
            actions: [
              Icon(Icons.sports_soccer, color: appTheme.primaryColor),
              GestureDetector(
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      backgroundColor: Colors.white,
                      content: Row(
                        children: [
                          const Icon(Icons.info_outline, color: Colors.red),
                          const SizedBox(width: 8),
                          Text(locale.noOtherSportsAvailableContactAdmin),
                        ],
                      ),
                    ),
                  );
                },
                child: DropdownButton<String>(
                  icon: const Icon(Icons.keyboard_arrow_down),
                  iconSize: 20,
                  iconEnabledColor: iconColor,
                  iconDisabledColor: iconColor,
                  hint: Padding(
                    padding: const EdgeInsetsDirectional.fromSTEB(8, 8, 8, 0),
                    child: Text(locale.football,
                        style: theme.textTheme.bodyMedium),
                  ),
                  items: const [],
                  underline: const SizedBox.shrink(),
                  onChanged: (value) {},
                ),
              ),
              const SizedBox(width: 16),
            ],
          ),
          body: Consumer<MatchViewModel>(
            builder: (context, vm, _) {
              return RefreshIndicator(
                onRefresh: () => vm.fetchUpcoming(),
                child: ListView(
                  physics: const BouncingScrollPhysics(),
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20.0),
                      child: Text(
                        locale.myMatches,
                        style: theme.textTheme.bodySmall!.copyWith(
                          color: Colors.white.withValues(alpha: 0.5),
                        ),
                      ),
                    ),

                    MatchList.horizontal(
                      locale.live,
                      '',
                      null,                     ),

                    if (_anchoredBanner != null)
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        width: _anchoredBanner!.size.width.toDouble(),
                        height: _anchoredBanner!.size.height.toDouble(),
                        child: AdWidget(ad: _anchoredBanner!),
                      ),

                    Padding(
                      padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
                      child: Text(
                        locale.upcomingMatches,
                        style: theme.textTheme.headlineSmall!.copyWith(
                          fontSize: 16,
                          color: Colors.black,
                        ),
                      ),
                    ),

                    // ── State handling ──
                    if (vm.isLoading)
                      const MatchListSkeleton(count: 5)
                    else if (vm.hasError)
                      Padding(
                        padding: const EdgeInsets.all(20),
                        child: Center(
                          child: Column(
                            children: [
                              Text('Failed to load matches',
                                  style: theme.textTheme.bodyMedium),
                              const SizedBox(height: 8),
                              TextButton(
                                onPressed: () => vm.fetchUpcoming(),
                                child: const Text('Retry'),
                              ),
                            ],
                          ),
                        ),
                      )
                    else
                      FadedSlideAnimation(
                        beginOffset: const Offset(0, 0.2),
                        endOffset: const Offset(0, 0),
                        slideCurve: Curves.linearToEaseOut,
                        child: ListView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: vm.upcomingMatches.length,
                          itemBuilder: (context, index) {
                            return ApiMatchCard(
                              vm.upcomingMatches[index],

                                  () => Navigator.push(
                                context,
                                MaterialPageRoute(builder: (_) =>  Contests(match: vm.upcomingMatches[index],)),
                              ),
                            );
                          },
                        ),
                      ),

                    const SizedBox(height: 20),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  });
  }
}


