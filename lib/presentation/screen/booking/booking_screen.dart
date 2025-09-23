import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:service_app/presentation/screen/booking/widget/company_card.dart';
import 'package:service_app/presentation/utils/theme/app_color.dart';
import 'package:service_app/presentation/widget/custom_app_bar.dart';
import 'package:service_app/presentation/widget/custom_card.dart';

@RoutePage()
class BookingScreen extends StatefulWidget {
  const BookingScreen({super.key});

  @override
  State<BookingScreen> createState() => _BookingScreenState();
}

class _BookingScreenState extends State<BookingScreen> {
  final _dateController = TextEditingController();
  final _phoneController = TextEditingController();
  final _additionalController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  String? _time;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final textTheme = theme.textTheme;
    return Scaffold(
      appBar: CustomAppBar(title: 'Booking'),
      body: Container(
        height: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: AppColors.appGradient,
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SingleChildScrollView(
          child: Column(
            children: [
              CompanyCard(),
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
                          'Select Date',
                          style: textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 8),
                    TextFormField(
                      controller: _dateController,
                      onTap: () {},
                      readOnly: true,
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
                          'Select Time',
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
                        int hour = index + 9;
                        bool isSelected = hour == 11;
                        return CustomCard(
                          borderRadius: 6,
                          padding: EdgeInsets.symmetric(vertical: 6),
                          gradient: isSelected
                              ? LinearGradient(colors: AppColors.gradientTime)
                              : null,
                          child: Center(
                            child: Text(
                              '$hour:00',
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
                          'Phone Number',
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
                          'Additional Notes',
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
                          'Any additional details you want to add...',
                          style: textTheme.bodyLarge?.copyWith(
                            color: AppColors.outline,
                          ),
                        ),
                      ),
                    ),
                    Text('Optional', style: textTheme.bodySmall),

                    SizedBox(height: 32),
                    ElevatedButton(
                      onPressed: () {},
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
                          borderRadius: BorderRadius.all(Radius.circular(12)),
                        ),
                        child: Container(
                          padding: EdgeInsets.symmetric(vertical: 16),
                          alignment: Alignment.center,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                FontAwesomeIcons.calendar,
                                size: 16,
                                color: Colors.white,
                              ),
                              SizedBox(width: 6),
                              Text(
                                'Book Appointment',
                                style: textTheme.labelLarge?.copyWith(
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
                          child: Text('Cancel', style: textTheme.titleMedium),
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
    );
  }
}
