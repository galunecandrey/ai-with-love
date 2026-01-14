import 'package:ai_with_love_app/features/chat/chat_room_screen.dart';
import 'package:ai_with_love_app/features/home/vm/home_viewmodel.dart' show HomeViewModel;
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:vitals_arch/vitals_arch.dart' show BindableWidget, Binder;
import 'package:vitals_core/vitals_core.dart';

@RoutePage()
class HomeScreen extends Binder<HomeViewModel> {
  const HomeScreen({
    super.key,
  }) : super();

  @override
  BindableWidget<HomeViewModel> buildWidget(BuildContext context) => const _HomeWidget();
}

class _HomeWidget extends BindableWidget<HomeViewModel> {
  const _HomeWidget({
    //ignore: unused_element
    super.key,
  });

  @override
  Widget build(BuildContext context) => DefaultTabController(
        length: 1,
        child: Scaffold(
          appBar: AppBar(
            title: const Text(
              'Day 2',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            bottom: const TabBar(
              tabs: [
                //for (final model in _kHuggingFaceModels)
                Tab(
                  text: 'AI Setup',
                ),
              ],
            ),
          ),
          body: const TabBarView(
            children: [
              //for (final model in _kHuggingFaceModels)
              ChatRoomScreen(
                options: AISession(
                  key: 'key_2026_01_14_02_15',
                  name: 'Assistant',
                  model: 'gpt-5-mini',
                  systemPrompt: kSystemJSONSchemaPrompt,
                ),
                type: AIAgentTypes.deff,
              ),
            ],
          ),
        ),
      );
}
