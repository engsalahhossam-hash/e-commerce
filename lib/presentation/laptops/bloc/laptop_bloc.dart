import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../domain/usecases/get_laptops_usecase.dart';
import 'laptop_event.dart';
import 'laptop_state.dart';

class LaptopBloc extends Bloc<LaptopEvent, LaptopState> {
  final GetLaptopsUseCase getLaptopsUseCase;

  LaptopBloc({required this.getLaptopsUseCase}) : super(const LaptopState()) {
    on<LoadLaptopsEvent>(_onLoadLaptops);
    on<ToggleSortOrderEvent>(_onToggleSortOrder);
  }

  Future<void> _onLoadLaptops(LoadLaptopsEvent event, Emitter<LaptopState> emit) async {
    emit(state.copyWith(isLoading: true));
    final items = await getLaptopsUseCase(ascending: state.ascending);
    emit(state.copyWith(laptops: items, isLoading: false));
  }

  Future<void> _onToggleSortOrder(ToggleSortOrderEvent event, Emitter<LaptopState> emit) async {
    final nextAsc = !state.ascending;
    emit(state.copyWith(isLoading: true, ascending: nextAsc));
    final items = await getLaptopsUseCase(ascending: nextAsc);
    emit(state.copyWith(laptops: items, ascending: nextAsc, isLoading: false));
  }
}