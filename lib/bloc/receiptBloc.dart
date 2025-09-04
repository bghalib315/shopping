import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:ourpro/data/state_types.dart';
import 'package:ourpro/helper/connectivity_service.dart';
import 'package:ourpro/model/ReceiptModel.dart';
import 'package:ourpro/model/customerModel.dart';
import 'package:ourpro/repo/ReceptRepo.dart';
import 'package:ourpro/repo/customer_repositry.dart';

final ConnectivityService connectivityService = ConnectivityService();

class ReceptBloc extends Bloc<ReceiptEvent, ReceiptState> {
  final ReceptRepository repository;

  ReceptBloc({required this.repository}) : super(ReceiptState()) {
    on<OnSubmit>(_onSubmit);
    on<ReceptLoadData>(_onLoadData);
  }
  void checkInternet() async {
    final connectivityService = ConnectivityService();
    bool isOnline = await connectivityService.isConnected();
    if (isOnline) {
      print('متصل بالإنترنت');
    } else {
      print('غير متصل بالإنترنت');
    }
  }

  Future<void> _onLoadData(
      ReceptLoadData event, Emitter<ReceiptState> emit) async {
    emit(state.copyWith(currentState: StateTypes.loading));
    try {
      checkInternet();
      var items = await repository.getAll();
      emit(state.copyWith(
        currentState: StateTypes.loaded,
        items: items,
        error: null,
      ));
    } catch (ex) {
      emit(state.copyWith(
          currentState: StateTypes.error, error: "Error: ${ex}"));
    }
  }

  Future<void> _onSubmit(OnSubmit event, Emitter<ReceiptState> emit) async {
    emit(state.copyWith(currentState: StateTypes.submitting));
    try {
      final isConnected = await connectivityService.isConnected();
       checkInternet();
      if (!isConnected) {
        var items = Receipt(
            customer_id: event.model.customer_id,
            amount: event.model.amount,
            date: event.model.date,
            status: 'Pending');
        var res = await repository.addlocal(items);
        if (res) {
          emit(state.copyWith(
            currentState: StateTypes.submitted,
            error: null,
            isUpdate: false,
            isDelet: false,
          ));
        } else {
          emit(state.copyWith(
              currentState: StateTypes.error, error: "Error: Adding Fialed"));
        }
        return;
      } else {
        var items = Receipt(
            customer_id: event.model.customer_id,
            amount: event.model.amount,
            date: event.model.date,
            status: 'Synced');
        //  var res2 = await repository.addlocal(items);
        var res = await repository.addServer(items);
        if (res) {
          emit(state.copyWith(
            currentState: StateTypes.submitted,
            error: null,
            isUpdate: false,
            isDelet: false,
          ));
        } else {
          emit(state.copyWith(
              currentState: StateTypes.error, error: "Error: Adding Fialed"));
        }
      }
    } on DioException catch (ex) {
      emit(state.copyWith(currentState: StateTypes.error, error: "Exp: ${ex}"));
      if (ex.response != null) {
        print('Error: ${ex.response!.data}');
        print('Status Code: ${ex.response!.statusCode}');
      } else {
        print('Error sending request: ${ex.message}');
      }
    }
  }
}

class ReceiptState {
  final StateTypes currentState;
  final String? error;
  final List<Receipt> items;
  final bool? isUpdate;
  final bool? isDelet;

  ReceiptState(
      {this.currentState = StateTypes.init,
      this.error,
      this.items = const [],
      this.isUpdate = false,
      this.isDelet = false});

  ReceiptState copyWith(
      {StateTypes? currentState,
      String? error,
      List<Receipt>? items,
      bool? isUpdate,
      bool? isDelet}) {
    return ReceiptState(
      currentState: currentState ?? this.currentState,
      error: error ?? this.error,
      items: items ?? this.items,
      isUpdate: isUpdate ?? this.isUpdate,
      isDelet: isDelet ?? this.isDelet,
    );
  }
}

abstract class ReceiptEvent {}

class OnSubmit extends ReceiptEvent {
  final Receipt model;

  OnSubmit(this.model);
}

class ReceptLoadData extends ReceiptEvent {}
