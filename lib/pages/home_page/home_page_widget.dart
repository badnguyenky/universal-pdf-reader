import '/components/mobile_nav_widget.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'home_page_model.dart';
export 'home_page_model.dart';

class HomePageWidget extends StatefulWidget {
  const HomePageWidget({super.key});

  static String routeName = 'HomePage';
  static String routePath = '/homePage';

  @override
  State<HomePageWidget> createState() => _HomePageWidgetState();
}

class _HomePageWidgetState extends State<HomePageWidget>
    with TickerProviderStateMixin {
  late HomePageModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => HomePageModel());

    _model.tabBarController = TabController(
      vsync: this,
      length: 5,
      initialIndex: 0,
    )
      ..addListener(() => safeSetState(() {}))
      ..addListener(() async {
        if (_model.tabBarController!.indexIsChanging) {
          return;
        }

        FFAppState().index = _model.tabBarCurrentIndex;
        safeSetState(() {});
      });
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    context.watch<FFAppState>();

    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        key: scaffoldKey,
        backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
        appBar: AppBar(
          backgroundColor: valueOrDefault<Color>(
            () {
              if (FFAppState().index == 0) {
                return FlutterFlowTheme.of(context).primaryBackground;
              } else if (FFAppState().index == 1) {
                return FlutterFlowTheme.of(context).pDFColor;
              } else if (FFAppState().index == 2) {
                return FlutterFlowTheme.of(context).wordColor;
              } else if (FFAppState().index == 3) {
                return FlutterFlowTheme.of(context).excelColor;
              } else {
                return FlutterFlowTheme.of(context).pPTColor;
              }
            }(),
            FlutterFlowTheme.of(context).primaryBackground,
          ),
          automaticallyImplyLeading: false,
          title: Text(
            'Universal PDF Reader',
            style: FlutterFlowTheme.of(context).headlineMedium.override(
                  font: GoogleFonts.poppins(
                    fontWeight:
                        FlutterFlowTheme.of(context).headlineMedium.fontWeight,
                    fontStyle:
                        FlutterFlowTheme.of(context).headlineMedium.fontStyle,
                  ),
                  color: FFAppState().index == 0
                      ? FlutterFlowTheme.of(context).primaryText
                      : FlutterFlowTheme.of(context).info,
                  fontSize: 18.0,
                  letterSpacing: 0.0,
                  fontWeight:
                      FlutterFlowTheme.of(context).headlineMedium.fontWeight,
                  fontStyle:
                      FlutterFlowTheme.of(context).headlineMedium.fontStyle,
                ),
          ),
          actions: [],
          centerTitle: false,
          elevation: 0.0,
        ),
        body: Stack(
          children: [
            Container(
              width: double.infinity,
              height: double.infinity,
              decoration: BoxDecoration(
                color: valueOrDefault<Color>(
                  () {
                    if (FFAppState().index == 0) {
                      return FlutterFlowTheme.of(context).primaryBackground;
                    } else if (FFAppState().index == 1) {
                      return FlutterFlowTheme.of(context).pDFColor;
                    } else if (FFAppState().index == 2) {
                      return FlutterFlowTheme.of(context).wordColor;
                    } else if (FFAppState().index == 3) {
                      return FlutterFlowTheme.of(context).excelColor;
                    } else {
                      return FlutterFlowTheme.of(context).pPTColor;
                    }
                  }(),
                  FlutterFlowTheme.of(context).primaryBackground,
                ),
              ),
              child: Column(
                children: [
                  Align(
                    alignment: Alignment(0.0, 0),
                    child: TabBar(
                      labelColor: FFAppState().index == 0
                          ? FlutterFlowTheme.of(context).primaryText
                          : FlutterFlowTheme.of(context).info,
                      unselectedLabelColor: FFAppState().index == 0
                          ? FlutterFlowTheme.of(context).secondaryText
                          : Color(0xB3FFFFFF),
                      labelStyle:
                          FlutterFlowTheme.of(context).titleMedium.override(
                                font: GoogleFonts.poppins(
                                  fontWeight: FlutterFlowTheme.of(context)
                                      .titleMedium
                                      .fontWeight,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .titleMedium
                                      .fontStyle,
                                ),
                                fontSize: 14.0,
                                letterSpacing: 0.0,
                                fontWeight: FlutterFlowTheme.of(context)
                                    .titleMedium
                                    .fontWeight,
                                fontStyle: FlutterFlowTheme.of(context)
                                    .titleMedium
                                    .fontStyle,
                              ),
                      unselectedLabelStyle:
                          FlutterFlowTheme.of(context).titleMedium.override(
                                font: GoogleFonts.poppins(
                                  fontWeight: FlutterFlowTheme.of(context)
                                      .titleMedium
                                      .fontWeight,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .titleMedium
                                      .fontStyle,
                                ),
                                fontSize: 14.0,
                                letterSpacing: 0.0,
                                fontWeight: FlutterFlowTheme.of(context)
                                    .titleMedium
                                    .fontWeight,
                                fontStyle: FlutterFlowTheme.of(context)
                                    .titleMedium
                                    .fontStyle,
                              ),
                      indicatorColor: FFAppState().index == 0
                          ? FlutterFlowTheme.of(context).primaryText
                          : FlutterFlowTheme.of(context).info,
                      tabs: [
                        Tab(
                          text: 'All',
                        ),
                        Tab(
                          text: 'PDF',
                        ),
                        Tab(
                          text: 'Word',
                        ),
                        Tab(
                          text: 'Excel',
                        ),
                        Tab(
                          text: 'PPT',
                        ),
                      ],
                      controller: _model.tabBarController,
                      onTap: (i) async {
                        [
                          () async {},
                          () async {},
                          () async {},
                          () async {},
                          () async {}
                        ][i]();
                      },
                    ),
                  ),
                  Expanded(
                    child: TabBarView(
                      controller: _model.tabBarController,
                      physics: const NeverScrollableScrollPhysics(),
                      children: [
                        KeepAliveWidgetWrapper(
                          builder: (context) => Column(
                            mainAxisSize: MainAxisSize.max,
                            children: [],
                          ),
                        ),
                        KeepAliveWidgetWrapper(
                          builder: (context) => Column(
                            mainAxisSize: MainAxisSize.max,
                            children: [],
                          ),
                        ),
                        KeepAliveWidgetWrapper(
                          builder: (context) => Column(
                            mainAxisSize: MainAxisSize.max,
                            children: [],
                          ),
                        ),
                        KeepAliveWidgetWrapper(
                          builder: (context) => Column(
                            mainAxisSize: MainAxisSize.max,
                            children: [],
                          ),
                        ),
                        KeepAliveWidgetWrapper(
                          builder: (context) => Column(
                            mainAxisSize: MainAxisSize.max,
                            children: [],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Align(
              alignment: AlignmentDirectional(0.0, 1.0),
              child: wrapWithModel(
                model: _model.mobileNavModel,
                updateCallback: () => safeSetState(() {}),
                child: MobileNavWidget(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
