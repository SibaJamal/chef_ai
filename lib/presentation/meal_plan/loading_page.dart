import 'package:chef_ai/application/daily_plan/daily_plan_bloc.dart';
import 'package:chef_ai/application/daily_plan/daily_plan_event.dart';
import 'package:chef_ai/application/daily_plan/daily_plan_state.dart';
import 'package:chef_ai/core/design_system/chef_design_system.dart';
import 'package:chef_ai/core/widgets/chef_app_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class LoadingPage extends StatefulWidget {
  const LoadingPage({super.key});

  @override
  State<LoadingPage> createState() => _LoadingPageState();
}

class _LoadingPageState extends State<LoadingPage> with TickerProviderStateMixin {
  static const _messages = [
    'Choosing seasonal ingredients',
    'Calculating nutrition balance',
    'Checking popular local dishes',
    'Personalizing taste preferences',
  ];

  late final AnimationController _pulseController;
  late final AnimationController _wobbleController;
  int _messageIndex = 1;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..repeat(reverse: true);
    _wobbleController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    )..repeat(reverse: true);

    Future<void>.delayed(const Duration(seconds: 3), _rotateMessage);
  }

  void _rotateMessage() {
    if (!mounted) return;
    setState(() => _messageIndex = (_messageIndex + 1) % _messages.length);
    Future<void>.delayed(const Duration(seconds: 3), _rotateMessage);
  }

  @override
  void dispose() {
    _pulseController.dispose();
    _wobbleController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<DailyPlanBloc, DailyPlanState>(
      listener: (context, state) {
        if (state is DailyPlanLoaded && state.currentPlan != null) {
          context.go('/daily-plan');
        }
        if (state is DailyPlanError) {
          context.go('/planner');
          showChefErrorSnackBar(context, message: state.message);
          context.read<DailyPlanBloc>().add(const DailyPlanErrorDismissed());
        }
      },
      child: Scaffold(
        appBar: const ChefAppBar(),
        body: Stack(
          children: [
            Positioned(
              top: -80,
              right: -40,
              child: Container(
                width: 240,
                height: 240,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: ChefColors.secondaryContainer.withValues(alpha: 0.2),
                ),
              ),
            ),
            Positioned(
              bottom: 80,
              left: -20,
              child: Container(
                width: 180,
                height: 180,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: ChefColors.primary.withValues(alpha: 0.05),
                ),
              ),
            ),
            Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: ChefSpacing.md),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SizedBox(
                      width: 192,
                      height: 192,
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          ScaleTransition(
                            scale: Tween<double>(begin: 1, end: 1.05).animate(
                              CurvedAnimation(
                                parent: _pulseController,
                                curve: Curves.easeInOut,
                              ),
                            ),
                            child: Container(
                              width: 192,
                              height: 192,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: ChefColors.secondaryContainer.withValues(alpha: 0.4),
                              ),
                            ),
                          ),
                          Container(
                            width: 128,
                            height: 128,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: ChefColors.surfaceContainerLowest,
                              border: Border.all(
                                color: ChefColors.primary.withValues(alpha: 0.05),
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: ChefColors.primary.withValues(alpha: 0.08),
                                  blurRadius: 16,
                                  offset: const Offset(0, 8),
                                ),
                              ],
                            ),
                            child: RotationTransition(
                              turns: Tween<double>(begin: -0.03, end: 0.03).animate(
                                CurvedAnimation(
                                  parent: _wobbleController,
                                  curve: Curves.easeInOut,
                                ),
                              ),
                              child: const Icon(
                                Icons.outdoor_grill,
                                size: 48,
                                color: ChefColors.primary,
                              ),
                            ),
                          ),
                          Positioned(
                            top: 8,
                            right: 20,
                            child: CircleAvatar(
                              radius: 20,
                              backgroundColor: ChefColors.secondary,
                              child: const Icon(Icons.eco, color: Colors.white, size: 20),
                            ),
                          ),
                          Positioned(
                            bottom: 16,
                            left: 12,
                            child: CircleAvatar(
                              radius: 24,
                              backgroundColor: ChefColors.primary,
                              child: const Icon(Icons.restaurant, color: Colors.white, size: 22),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: ChefSpacing.lg),
                    Text(
                      'Designing your meal plan',
                      textAlign: TextAlign.center,
                      style: ChefTypography.headlineLgMobile.copyWith(color: ChefColors.primary),
                    ),
                    const SizedBox(height: ChefSpacing.xs),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Flexible(
                          child: Text(
                            _messages[_messageIndex],
                            textAlign: TextAlign.center,
                            style: ChefTypography.bodyLg.copyWith(color: ChefColors.onSurfaceVariant),
                          ),
                        ),
                        const SizedBox(width: ChefSpacing.xs),
                        _LoadingDots(),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _LoadingDots extends StatefulWidget {
  @override
  State<_LoadingDots> createState() => _LoadingDotsState();
}

class _LoadingDotsState extends State<_LoadingDots> {
  int _active = 0;

  @override
  void initState() {
    super.initState();
    Future<void>.delayed(const Duration(milliseconds: 400), _tick);
  }

  void _tick() {
    if (!mounted) return;
    setState(() => _active = (_active + 1) % 3);
    Future<void>.delayed(const Duration(milliseconds: 400), _tick);
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(3, (index) {
        return Container(
          margin: const EdgeInsets.symmetric(horizontal: 2),
          width: 6,
          height: 6,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: ChefColors.secondary.withValues(
              alpha: index == _active ? 1 : 0.2,
            ),
          ),
        );
      }),
    );
  }
}
