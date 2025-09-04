import 'package:bloc/bloc.dart';
import 'package:ourpro/data/state_types.dart';
import 'package:ourpro/model/customerModel.dart';
import 'package:ourpro/repo/customer_repositry.dart';

class customerBloc extends Bloc<customerEvent, CustomerState> {
  final CustomerRepository repository;

  customerBloc({required this.repository}) : super(CustomerState()) {
    on<Submit>(_onSubmit);
    on<CustomerLoadData>(_onLoadData);
    on<deleteCustomer>(_ondeletCustomer);
    on<updateCustomer>(_onUpdateCustomer);
  }

  Future<void> _onLoadData(
      CustomerLoadData event, Emitter<CustomerState> emit) async {
    emit(state.copyWith(currentState: StateTypes.loading));
    try {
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

  Future<void> _onSubmit(Submit event, Emitter<CustomerState> emit) async {
    emit(state.copyWith(currentState: StateTypes.submitting));
    try {
      print('${event.model.Name}');
      var res = await repository.add(event.model);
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
    } catch (ex) {
      emit(state.copyWith(currentState: StateTypes.error, error: "Exp: ${ex}"));
    }
  }

  Future<void> _ondeletCustomer(
      deleteCustomer event, Emitter<CustomerState> emit) async {
    emit(state.copyWith(currentState: StateTypes.submitting));
    try {
      var res = await repository.delete(event.CusId);

      if (res) {
        emit(state.copyWith(
            currentState: StateTypes.submitted,
            error: null,
            isUpdate: false,
            isDelet: true));
      } else {
        emit(state.copyWith(
          currentState: StateTypes.error,
          error: "Error: Deleting Fialed",
        ));
      }
    } catch (ex) {
      emit(state.copyWith(
        currentState: StateTypes.error,
        error: "Exp: ${ex}",
      ));
    }
  }

  Future<void> _onUpdateCustomer(
      updateCustomer event, Emitter<CustomerState> emit) async {
    emit(state.copyWith(currentState: StateTypes.submitting));
    try {
      var res = await repository.update(event.model, event.CusId);

      if (res) {
        emit(state.copyWith(
          currentState: StateTypes.submitted,
          error: null,
          isUpdate: true,
          isDelet: false,
        ));
      } else {
        emit(state.copyWith(
          currentState: StateTypes.error,
          error: "Error: Updating Fialed",
        ));
      }
    } catch (ex) {
      emit(state.copyWith(
        currentState: StateTypes.error,
        error: "Exp: ${ex}",
      ));
    }
  }
}

class CustomerState {
  final StateTypes currentState;
  final String? error;
  final List<customerModel> items;
  final bool? isUpdate;
  final bool? isDelet;

  CustomerState(
      {this.currentState = StateTypes.init,
      this.error,
      this.items = const [],
      this.isUpdate = false,
      this.isDelet = false});

  CustomerState copyWith(
      {StateTypes? currentState,
      String? error,
      List<customerModel>? items,
      bool? isUpdate,
      bool? isDelet}) {
    return CustomerState(
      currentState: currentState ?? this.currentState,
      error: error ?? this.error,
      items: items ?? this.items,
      isUpdate: isUpdate ?? this.isUpdate,
      isDelet: isDelet ?? this.isDelet,
    );
  }
}

abstract class customerEvent {}

class Submit extends customerEvent {
  final customerModel model;

  Submit(this.model);
}

class deleteCustomer extends customerEvent {
  final int CusId;

  deleteCustomer(this.CusId);
}

class updateCustomer extends customerEvent {
  final customerModel model;
  final int CusId;

  updateCustomer(this.model, this.CusId);
}

class CustomerLoadData extends customerEvent {}
