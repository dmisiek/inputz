import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:inputz/inputz.dart';
import 'package:inputz_example/common/models/result.dart';
import 'package:inputz_example/features/pricing/infrastructure/pricing_repository.dart';
import 'package:inputz_example/features/pricing/ui/helpers/pricing_calculator.dart';
import 'package:inputz_example/features/pricing/ui/models/pricing_inputs.dart';

part 'pricing_cubit.freezed.dart';

part 'pricing_event.dart';

part 'pricing_state.dart';

class PricingCubit(final PricingRepository _repository)
    extends Cubit<PricingState> {
  this : super(const PricingState());

  final _calculator = PricingCalculator();

  void handleEvent(PricingEvent event) {
    if (state.submission.isPending) return;

    switch (event) {
      case _QuantityChanged(:final value):
        _recalculate(
          state.copyWith(quantity: state.quantity.updated(value)),
          changedField: .quantity,
        );

      case _UnitPriceChanged(:final value):
        _recalculate(
          state.copyWith(unitPrice: state.unitPrice.updated(value)),
          changedField: .unitPrice,
        );

      case _TotalPriceChanged(:final value):
        _recalculate(
          state.copyWith(totalPrice: state.totalPrice.updated(value)),
          changedField: .totalPrice,
        );

      case _Submitted():
        if (state.isValid) {
          unawaited(_submit());
        } else {
          emit(state.markAllAsDirty());
        }
    }
  }

  void _recalculate(PricingState state, {required PricingField changedField}) {
    final prices = _calculator.calc(
      changedField: changedField,
      quantity: state.quantity.value,
      unitPrice: state.unitPrice.value,
      totalPrice: state.totalPrice.value,
    );

    // A price the calculator kept stays pure, so it shows no error yet.
    emit(
      state.copyWith(
        unitPrice: prices.unitPrice == state.unitPrice.value
            ? state.unitPrice
            : state.unitPrice.updated(prices.unitPrice),
        totalPrice: prices.totalPrice == state.totalPrice.value
            ? state.totalPrice
            : state.totalPrice.updated(prices.totalPrice),
      ),
    );
  }

  Future<void> _submit() async {
    emit(state.copyWith(submission: const .pending()));

    try {
      await _repository.save(
        quantity: .parse(state.quantity.value),
        unitPrice: .parse(state.unitPrice.value),
        totalPrice: .parse(state.totalPrice.value),
      );
      if (isClosed) return;
      emit(state.copyWith(submission: const .completed(.ok('Prices saved'))));
    } on Exception catch (error) {
      if (isClosed) return;
      emit(state.copyWith(submission: .completed(.error(error))));
    }
  }
}
