import 'package:bloc/bloc.dart';
import 'package:ourpro/data/state_types.dart';
import 'package:ourpro/model/usersModel.dart';
import 'package:ourpro/repo/user_erpositry.dart';


class UserBloc extends Bloc<UserEvent, UserState> {
  final UserRepository repository;

  UserBloc({required this.repository}) : super(UserState()) {
    on<Submit>(_onSubmit);
    on<UserLoadData>(_onLoadData);
    on<UserLoadData>(_onLoadData);
    on<UserLoadData>(_onLoadData);
  }

  Future<void> _onLoadData(
    UserLoadData event,
    Emitter<UserState> emit,
  ) async {
    emit(
      state.copyWith(
        currentState: StateTypes.loading,
      ),
    );
    try {
      var items = await repository.getAll();
      emit(
        state.copyWith(
          currentState: StateTypes.loaded,
          useritems: items,
          error: null,
        ),
      );
    } catch (ex) {
      emit(
        state.copyWith(
          currentState: StateTypes.error,
          error: "Error: ${ex}",
        ),
      );
    }
  }

  Future<void> _onSubmit(
    Submit event,
    Emitter<UserState> emit,
  ) async {
    emit(
      state.copyWith(currentState: StateTypes.submitting),
    );
    try {
      var res = await repository.add(event.model);
      if (res) {
        emit(
          state.copyWith(
            currentState: StateTypes.submitted,
            error: null,
             isUpdate: false,
          isDelet: false,
          ),
        );
      } else {
        emit(
          state.copyWith(
            currentState: StateTypes.error,
            error: "Error: Adding Fialed",
          ),
        );
      }
    } catch (ex) {
      emit(
        state.copyWith(
          currentState: StateTypes.error,
          error: "Exp: ${ex}",
        ),
      );
    }
  }

  Future<void> _onUpdateUser(
    updateUser event,
    Emitter<UserState> emit,
  ) async {
    emit(
      state.copyWith(
        currentState: StateTypes.submitting,
      ),
    );
    try {
      var res = await repository.update(
        event.model,
        event.Userid,
      );
      if (res) {
        emit(
          state.copyWith(
            currentState: StateTypes.submitted,
            error: null,
              isUpdate: true,
          isDelet: false,
          ),
        );
      } else {
        emit(
          state.copyWith(
            currentState: StateTypes.error,
            error: "Error: Updating Fialed",
          ),
        );
      }
    } catch (ex) {
      emit(
        state.copyWith(
          currentState: StateTypes.error,
          error: "Exp: ${ex}",
        ),
      );
    }
  }

  Future<void> _ondeletUser(
    DeletUser event,
    Emitter<UserState> emit,
  ) async {
    emit(
      state.copyWith(
        currentState: StateTypes.submitting,
      ),
    );
    try {
      var res = await repository.delete(event.Userid);
      if (res) {
        emit(
          state.copyWith(
            currentState: StateTypes.submitted,
            error: null,
              isUpdate: false,
          isDelet: true,
          ),
        );
      } else {
        emit(
          state.copyWith(
            currentState: StateTypes.error,
            error: "Error: Deleting Fialed",
          ),
        );
      }
    } catch (ex) {
      emit(
        state.copyWith(
          currentState: StateTypes.error,
          error: "Exp: ${ex}",
        ),
      );
    }
  }
}

class UserState {
  final StateTypes currentState;
  final String? error;
  final List<UsersModel> useritems;
  final bool isUpdate, isDelet;

  UserState({
    this.currentState = StateTypes.init,
    this.error,
    this.useritems = const [],
    this.isUpdate = false,
    this.isDelet = false,
  });

  UserState copyWith({
    StateTypes? currentState,
    String? error,
    List<UsersModel>? useritems,
    bool? isUpdate,
    bool? isDelet,
  }) {
    return UserState(
      currentState: currentState ?? this.currentState,
      error: error ?? this.error,
      useritems: useritems ?? this.useritems,
      isUpdate: isUpdate ?? this.isUpdate,
      isDelet: isDelet ?? this.isDelet,
    );
  }
}

abstract class UserEvent {}

class Submit extends UserEvent {
  final UsersModel model;

  Submit(this.model);
}

class updateUser extends UserEvent {
  final UsersModel model;
  final int Userid;

  updateUser(this.model, this.Userid);
}

class DeletUser extends UserEvent {
  final int Userid;

  DeletUser(this.Userid);
}

class UserLoadData extends UserEvent {}
