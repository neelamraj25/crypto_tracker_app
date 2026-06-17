import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecases/get_coin_detail.dart';
import '../../../../core/utils/result.dart';
import 'coin_detail_event.dart';
import 'coin_detail_state.dart';

class CoinDetailBloc extends Bloc<CoinDetailEvent, CoinDetailState> {
  final GetCoinDetail getCoinDetail;

  CoinDetailBloc({required this.getCoinDetail})
      : super(const CoinDetailState()) {
    on<LoadCoinDetail>(_onLoad);
  }

  Future<void> _onLoad(LoadCoinDetail event, Emitter<CoinDetailState> emit) async {
    emit(state.copyWith(status: CoinDetailStatus.loading));
    final result = await getCoinDetail(event.coinId);
    if (result is Success) {
      emit(state.copyWith(
          status: CoinDetailStatus.success, coinDetail: (result as Success).data));
    } else {
      emit(state.copyWith(
          status: CoinDetailStatus.failure,
          errorMessage: (result as Failure).message));
    }
  }
}
