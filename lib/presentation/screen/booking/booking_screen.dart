import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:service_app/domain/model/booking/booking_req.dart';
import 'package:service_app/domain/model/service/service_response.dart';
import 'package:service_app/l10n/app_localizations.dart';
import 'package:service_app/presentation/screen/booking/widget/company_card.dart';
import 'package:service_app/presentation/screen/booking_list/provider/booking_notifier.dart';
import 'package:service_app/presentation/screen/service_companys/provider/service_notifier.dart';
import 'package:service_app/presentation/service/locale_notifier.dart';
import 'package:service_app/presentation/utils/app_route/app_route.gr.dart';
import 'package:service_app/presentation/utils/extension/date_extension.dart';
import 'package:service_app/presentation/utils/theme/app_color.dart';
import 'package:service_app/presentation/widget/custom_app_bar.dart';
import 'package:service_app/presentation/widget/custom_card.dart';
import 'package:service_app/presentation/widget/custom_toast.dart';

@RoutePage()
class BookingScreen extends ConsumerStatefulWidget {
  const BookingScreen({super.key, required this.id});

  final int id;

  @override
  ConsumerState<BookingScreen> createState() => _BookingScreenState();
}

class _BookingScreenState extends ConsumerState<BookingScreen> {
  final _dateController = TextEditingController();
  final _phoneController = TextEditingController();
  final _additionalController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  String? _time;
  DateTime? _selectedDate;

  void selectDate() async {
    final selectedDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2100),
    );
    if (selectedDate != null) {
      _dateController.text = selectedDate.format();
      _selectedDate = selectedDate;
    }
  }

  void submitBooking(ServiceResponse service) async {
    FocusManager.instance.primaryFocus?.unfocus();

    if (_time == null) return CustomToast.error(msg: 'Please select time');

    final req = BookingReq(
      bookingDate: _selectedDate,
      mobileNo: _phoneController.text,
      notes: _additionalController.text,
      serviceId: widget.id.toString(),
      scheduleTime: _time,
      price: service.price,
    );
    final result = await ref.read(bookingProvider.notifier).submitBooking(req);
    if (result.status) {
      if (mounted) {
        Navigator.pop(context);
        context.router.push(BookingSuccessRoute(booking: result.data));
      }
    } else {
      CustomToast.error(msg: result.message);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final textTheme = theme.textTheme;
    final lang = AppLocalizations.of(context)!;
    final serviceState = ref.watch(serviceProvider);
    final service = serviceState.getServiceById(widget.id);
    final bookingState = ref.watch(bookingProvider);
    final locate = ref.watch(localeProvider);

    return Directionality(
      textDirection: TextDirection.ltr,
      child: Scaffold(
        appBar: CustomAppBar(title: lang.booking),
        body: Container(
          height: double.infinity,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: AppColors.appGradient,
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),
          child: Localizations.override(
            context: context,
            locale: locate,
            child: SingleChildScrollView(
              child: Form(
                key: _formKey,
                child: Column(
                  children: [
                    CompanyCard(
                      serviceCompany: service?.provider ?? ServiceCompany(),
                    ),
                    CustomCard(
                      margin: EdgeInsets.fromLTRB(16, 0, 16, 16),
                      padding: EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Row(
                            children: [
                              Icon(
                                FontAwesomeIcons.calendar,
                                size: 16,
                                color: Colors.blueAccent,
                              ),
                              SizedBox(width: 6),
                              Text(
                                lang.selectDate,
                                style: textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 8),
                          TextFormField(
                            controller: _dateController,
                            onTap: selectDate,
                            readOnly: true,
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return lang.empty;
                              }
                              return null;
                            },
                            decoration: InputDecoration(
                              hint: Text(
                                'dd/mm/yyyy',
                                style: textTheme.bodyLarge?.copyWith(
                                  color: AppColors.outline,
                                ),
                              ),
                            ),
                          ),
                          SizedBox(height: 16),
                          Row(
                            children: [
                              Icon(
                                FontAwesomeIcons.clock,
                                size: 16,
                                color: Colors.deepPurpleAccent,
                              ),
                              SizedBox(width: 6),
                              Text(
                                lang.selectTime,
                                style: textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 16),
                          MasonryGridView.count(
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            crossAxisCount: 4,
                            itemCount: 12,
                            crossAxisSpacing: 16,
                            mainAxisSpacing: 32,
                            padding: EdgeInsets.only(left: 16),
                            itemBuilder: (context, index) {
                              String hour = '${index + 9}:00';
                              bool isSelected = hour == _time;
                              return CustomCard(
                                onTap: () {
                                  _time = hour.toString();
                                  setState(() {});
                                },
                                borderRadius: 6,
                                padding: EdgeInsets.symmetric(vertical: 6),
                                gradient: isSelected
                                    ? LinearGradient(
                                        colors: AppColors.gradientTime,
                                      )
                                    : null,
                                child: Center(
                                  child: Text(
                                    hour,
                                    style: textTheme.titleSmall?.copyWith(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 14,
                                      color: isSelected ? Colors.white : null,
                                    ),
                                  ),
                                ),
                              );
                            },
                          ),
                          SizedBox(height: 32),
                          Row(
                            children: [
                              Icon(
                                FontAwesomeIcons.phone,
                                size: 16,
                                color: Colors.green,
                              ),
                              SizedBox(width: 6),
                              Text(
                                lang.phoneNumber,
                                style: textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 8),
                          TextFormField(
                            decoration: InputDecoration(
                              hint: Text(
                                '+966xxxxxxxx',
                                style: textTheme.bodyLarge?.copyWith(
                                  color: AppColors.outline,
                                ),
                              ),
                            ),
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return lang.empty;
                              }
                              return null;
                            },
                            keyboardType: TextInputType.phone,
                            controller: _phoneController,
                            onTap: () {},
                          ),
                          SizedBox(height: 16),
                          Row(
                            children: [
                              Icon(
                                FontAwesomeIcons.noteSticky,
                                size: 16,
                                color: Colors.deepOrangeAccent,
                              ),
                              SizedBox(width: 6),
                              Text(
                                lang.additionalNotes,
                                style: textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 8),
                          TextFormField(
                            controller: _additionalController,
                            onTap: () {},
                            maxLines: 3,
                            decoration: InputDecoration(
                              hint: Text(
                                lang.additionalNoteHint,
                                style: textTheme.bodyLarge?.copyWith(
                                  color: AppColors.outline,
                                ),
                              ),
                            ),
                          ),
                          Text(lang.optional, style: textTheme.bodySmall),

                          SizedBox(height: 32),
                          ElevatedButton(
                            onPressed: () {
                              if (_formKey.currentState!.validate()) {
                                submitBooking(service!);
                              }
                            },
                            style: ElevatedButton.styleFrom(
                              padding: EdgeInsets.zero,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                              backgroundColor: Colors.transparent,
                              shadowColor: Colors.transparent,
                              elevation: 0,
                            ),
                            child: Ink(
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  colors: AppColors.gradientBooking,
                                ),
                                borderRadius: BorderRadius.all(
                                  Radius.circular(12),
                                ),
                              ),
                              child: Container(
                                height: 50,
                                alignment: Alignment.center,
                                child: bookingState.isActionLoading
                                    ? SizedBox(
                                        height: 30,
                                        width: 30,
                                        child: const CircularProgressIndicator(
                                          color: Colors.white,
                                        ),
                                      )
                                    : Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          Icon(
                                            FontAwesomeIcons.calendar,
                                            size: 16,
                                            color: Colors.white,
                                          ),
                                          SizedBox(width: 6),
                                          Text(
                                            lang.bookAppointment,
                                            style: textTheme.labelLarge
                                                ?.copyWith(
                                                  color: Colors.white,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                          ),
                                        ],
                                      ),
                              ),
                            ),
                          ),

                          Padding(
                            padding: const EdgeInsets.all(24),
                            child: Align(
                              alignment: Alignment.center,
                              child: InkWell(
                                onTap: () {
                                  context.router.pop();
                                },
                                child: Text(
                                  lang.cancel,
                                  style: textTheme.titleMedium,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
