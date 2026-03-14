import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';

typedef ViewModelWidgetBuilder<T extends ChangeNotifier> = Widget Function(
  BuildContext context,
  T viewModel,
);

/// Minimal MVVM helper without extra dependencies (no Provider/Riverpod).
///
/// - Creates the ViewModel once.
/// - Disposes it automatically.
/// - Rebuilds the UI when `notifyListeners()` is called.
class ViewModelBuilder<T extends ChangeNotifier> extends StatefulWidget {
  final T Function() create;
  final ViewModelWidgetBuilder<T> builder;
  final void Function(T viewModel)? onInit;

  const ViewModelBuilder({
    super.key,
    required this.create,
    required this.builder,
    this.onInit,
  });

  @override
  State<ViewModelBuilder<T>> createState() => _ViewModelBuilderState<T>();
}

class _ViewModelBuilderState<T extends ChangeNotifier>
    extends State<ViewModelBuilder<T>> {
  late final T _viewModel;

  @override
  void initState() {
    super.initState();
    _viewModel = widget.create();
    widget.onInit?.call(_viewModel);
  }

  @override
  void dispose() {
    _viewModel.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _viewModel,
      builder: (context, _) => widget.builder(context, _viewModel),
    );
  }
}

