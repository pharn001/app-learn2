import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_application_1/src/pages/office/model_office.dart';
import 'package:flutter_application_1/src/pages/office/page.dart';

part 'office_event.dart';
part 'office_state.dart';

class OfficeBloc extends Bloc<OfficeEvent, OfficeState> { 
  OfficeBloc() : super(OfficeState()) {
    on<OfficeEvent>((event, emit) {
      // TODO: implement event handler
    });
  
  }
}
