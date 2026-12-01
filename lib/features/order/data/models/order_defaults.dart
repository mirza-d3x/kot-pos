import 'package:kot_pos/core/config/pos_defaults.dart';

abstract final class OrderDefaults {
  static const Map<String, Object> header = {
    'customerId': 1,
    'employeeId': 1,
    'dayId': 1,
    'shiftId': 1,
    'discAmount': 0,
    'discPer': 0,
    'serviceCharge': 0,
    'levy': 0,
    'orderTypeId': PosDefaults.takeAwayOrderTypeId,
    'sectionId': 0,
    'tableId': 0,
    'guestNo': 0,
    'vehicleCustomerName': '',
    'vehicleNo': '',
    'addressId': 0,
    'missedCall': false,
    'contactNo': '',
    'note': '',
    'change': '',
    'isComing': false,
    'providerNo': '',
    'deliveryCharge': 0,
  };

  static const Map<String, Object> detail = {
    'unitId': PosDefaults.unitId,
    'discPer': 0,
    'discAmount': 0,
    'serviceCharge': 0,
    'levy': 0,
    'complimentaryStatus': false,
  };
}
