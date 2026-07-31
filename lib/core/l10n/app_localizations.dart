import 'package:flutter/material.dart';

class AppLocalizations {
  final Locale locale;

  AppLocalizations(this.locale);

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const Map<String, Map<String, String>> _localizedValues = {
    'en': {
      'current_location': 'Current Location',
      'location_city': 'San Francisco, CA',
      'service_categories': 'Service Categories',
      'popular_services': 'Popular Services',
      'see_all': 'See All',
      'services': 'Services',
      'search_services': 'Search services...',
      'no_services': 'No services found.',
      'service_details': 'Service Details',
      'description': 'Description',
      'add_to_cart': 'Add to Cart',
      'added_to_cart': 'Added to Cart Successfully!',
      'cart': 'Cart',
      'cart_empty': 'Your cart is empty',
      'subtotal': 'Subtotal',
      'platform_fee': 'Platform Fee',
      'grand_total': 'Grand Total',
      'proceed_to_booking': 'Proceed to Booking',
      'booking_details': 'Booking Details',
      'select_date': 'Select Date',
      'choose_date': 'Choose a date',
      'select_time': 'Select Time Slot',
      'address_details': 'Address Details',
      'full_address': 'Full Address',
      'phone_number': 'Phone Number',
      'special_instructions': 'Any special instructions? (Optional)',
      'confirm_booking': 'Confirm Booking',
      'booking_confirmed': 'Booking Confirmed!',
      'booking_msg': 'Your service has been successfully booked.',
      'booking_id': 'BOOKING ID',
      'go_home': 'Go to Home',
      'english': 'English',
      'spanish': 'Español',
      'arabic': 'العربية',
    },
    'es': {
      'current_location': 'Ubicación Actual',
      'location_city': 'San Francisco, CA',
      'service_categories': 'Categorías de Servicios',
      'popular_services': 'Servicios Populares',
      'see_all': 'Ver Todo',
      'services': 'Servicios',
      'search_services': 'Buscar servicios...',
      'no_services': 'No se encontraron servicios.',
      'service_details': 'Detalles del Servicio',
      'description': 'Descripción',
      'add_to_cart': 'Añadir al Carrito',
      'added_to_cart': '¡Añadido al carrito con éxito!',
      'cart': 'Carrito',
      'cart_empty': 'Tu carrito está vacío',
      'subtotal': 'Subtotal',
      'platform_fee': 'Tarifa de Plataforma',
      'grand_total': 'Total General',
      'proceed_to_booking': 'Proceder a Reserva',
      'booking_details': 'Detalles de Reserva',
      'select_date': 'Seleccionar Fecha',
      'choose_date': 'Elige una fecha',
      'select_time': 'Seleccionar Horario',
      'address_details': 'Detalles de Dirección',
      'full_address': 'Dirección Completa',
      'phone_number': 'Número de Teléfono',
      'special_instructions': '¿Instrucciones especiales? (Opcional)',
      'confirm_booking': 'Confirmar Reserva',
      'booking_confirmed': '¡Reserva Confirmada!',
      'booking_msg': 'Tu servicio ha sido reservado.',
      'booking_id': 'ID DE RESERVA',
      'go_home': 'Ir al Inicio',
      'english': 'Inglés',
      'spanish': 'Español',
      'arabic': 'Árabe',
    },
    'ar': {
      'current_location': 'الموقع الحالي',
      'location_city': 'سان فرانسيسكو، كاليفورنيا',
      'service_categories': 'فئات الخدمات',
      'popular_services': 'خدمات شائعة',
      'see_all': 'عرض الكل',
      'services': 'الخدمات',
      'search_services': 'البحث عن خدمات...',
      'no_services': 'لم يتم العثور على خدمات.',
      'service_details': 'تفاصيل الخدمة',
      'description': 'الوصف',
      'add_to_cart': 'أضف إلى السلة',
      'added_to_cart': 'تمت الإضافة إلى السلة بنجاح!',
      'cart': 'عربة التسوق',
      'cart_empty': 'عربة التسوق فارغة',
      'subtotal': 'المجموع الفرعي',
      'platform_fee': 'رسوم المنصة',
      'grand_total': 'المجموع الإجمالي',
      'proceed_to_booking': 'متابعة الحجز',
      'booking_details': 'تفاصيل الحجز',
      'select_date': 'حدد تاريخ',
      'choose_date': 'اختر موعدا',
      'select_time': 'حدد الوقت',
      'address_details': 'تفاصيل العنوان',
      'full_address': 'العنوان بالكامل',
      'phone_number': 'رقم الهاتف',
      'special_instructions': 'أي تعليمات خاصة؟ (اختياري)',
      'confirm_booking': 'تأكيد الحجز',
      'booking_confirmed': 'تم تأكيد الحجز!',
      'booking_msg': 'تم حجز خدمتك بنجاح.',
      'booking_id': 'رقم الحجز',
      'go_home': 'الذهاب إلى الصفحة الرئيسية',
      'english': 'إنجليزي',
      'spanish': 'إسباني',
      'arabic': 'عربي',
    },
  };

  String translate(String key) {
    return _localizedValues[locale.languageCode]?[key] ?? key;
  }
}

class AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const AppLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) => ['en', 'es', 'ar'].contains(locale.languageCode);

  @override
  Future<AppLocalizations> load(Locale locale) async {
    return AppLocalizations(locale);
  }

  @override
  bool shouldReload(AppLocalizationsDelegate old) => false;
}
