// import 'dart:io';
//
// import 'package:auto_route/annotations.dart';
// import 'package:flutter/material.dart';
// import 'package:service_app/presentation/enum/toast_type.dart';
// import 'package:service_app/presentation/screen/profile/provider/profile_provider.dart';
// import 'package:service_app/presentation/screen/profile/widget/profile_save_button.dart';
// import 'package:service_app/presentation/utils/extension/context_extension.dart';
// import 'package:service_app/presentation/utils/theme/app_color.dart';
// import 'package:service_app/presentation/widget/custom_app_bar.dart';
// import 'package:service_app/presentation/widget/custom_card.dart';
// import 'package:service_app/presentation/widget/custom_toast.dart';
// import 'package:service_app/presentation/widget/loading.dart';
// import 'package:image_picker/image_picker.dart';
// import 'package:provider/provider.dart';
//
// @RoutePage()
// class ProfileScreen extends StatefulWidget {
//   const ProfileScreen({super.key});
//
//   @override
//   State<ProfileScreen> createState() => _ProfileScreenState();
// }
//
// class _ProfileScreenState extends State<ProfileScreen> {
//   final _nameController = TextEditingController();
//   final _emailController = TextEditingController();
//   final _phoneController = TextEditingController();
//   final _addressController = TextEditingController();
//
//   final ValueNotifier<bool> _isSaveEnabled = ValueNotifier<bool>(false);
//
//   String _originalName = '';
//   String _originalEmail = '';
//   String _originalPhone = '';
//   String _originalAddress = '';
//
//   File? _imageFile;
//
//   final ImagePicker _picker = ImagePicker();
//
//   Future<void> _pickImage() async {
//     try {
//       final XFile? pickedFile =
//           await _picker.pickImage(source: ImageSource.gallery);
//       if (pickedFile != null) {
//         setState(() {
//           _imageFile = File(pickedFile.path);
//         });
//       }
//     } catch (e) {
//       print("Image selection error: $e");
//     }
//   }
//
//   @override
//   void initState() {
//     fetchProfile();
//     setDefaultValue();
//     _nameController.addListener(_checkForChanges);
//     _emailController.addListener(_checkForChanges);
//     _phoneController.addListener(_checkForChanges);
//     _addressController.addListener(_checkForChanges);
//     super.initState();
//   }
//
//   void fetchProfile() async {
//     await context.read<ProfileProvider>().fetchProfile();
//     setDefaultValue();
//   }
//
//   void setDefaultValue() {
//     final user = context.read<ProfileProvider>().profileResponse?.user;
//     _originalName = user?.fullName ?? '';
//     _originalEmail = user?.email ?? '';
//     _originalPhone = user?.mobile ?? '';
//     _originalAddress = user?.address ?? '';
//
//     _nameController.text = _originalName;
//     _emailController.text = _originalEmail;
//     _phoneController.text = _originalPhone;
//     _addressController.text = _originalAddress;
//   }
//
//   void _checkForChanges() {
//     final hasChanged = _nameController.text != _originalName ||
//         _emailController.text != _originalEmail ||
//         _phoneController.text != _originalPhone ||
//         _addressController.text != _originalAddress;
//
//     _isSaveEnabled.value = hasChanged;
//   }
//
//   void saveProfile(bool hasDataChange) async {
//     FocusManager.instance.primaryFocus?.unfocus();
//     showLoading();
//
//     final result = await Future.wait([
//       if (hasDataChange)
//         context.read<ProfileProvider>().updateProfile(
//               email: _emailController.text,
//               name: _nameController.text,
//               phone: _phoneController.text,
//               address: _addressController.text,
//             ),
//       if (_imageFile != null)
//         context.read<ProfileProvider>().updateImage(file: _imageFile!),
//     ]);
//
//     result.firstOrNull?.when(
//       success: (value, message) {
//         Navigator.pop(context);
//         updateChanges();
//         CustomToast.show(context, type: ToastType.success, msg: message ?? '');
//       },
//       failure: (failure) {
//         Navigator.pop(context);
//         CustomToast.show(context, type: ToastType.error, msg: failure.message);
//       },
//     );
//   }
//
//   void updateChanges() {
//     _imageFile = null;
//     _originalName = _nameController.text;
//     _originalEmail = _emailController.text;
//     _originalPhone = _phoneController.text;
//     _originalAddress = _addressController.text;
//     _isSaveEnabled.value = false;
//   }
//
//   void showLoading() {
//     showDialog(
//       context: context,
//       barrierDismissible: false,
//       builder: (context) => const Loading(),
//     );
//   }
//
//   @override
//   void dispose() {
//     _nameController.dispose();
//     _emailController.dispose();
//     _phoneController.dispose();
//     _addressController.dispose();
//     _isSaveEnabled.dispose();
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     final theme = context.theme;
//     final provider = Provider.of<ProfileProvider>(context);
//     final user = provider.profileResponse?.user;
//     return Scaffold(
//       backgroundColor: theme.colorScheme.onSecondary,
//       appBar: const CustomAppBar(title: 'Profile'),
//       body: Column(
//         children: [
//           Expanded(
//             child: SingleChildScrollView(
//               child: Padding(
//                 padding: const EdgeInsets.all(32),
//                 child: Column(
//                   children: [
//                     Stack(
//                       children: [
//                         CustomCard(
//                           borderColor: AppColor.primary,
//                           borderRadius: 75,
//                           child: _imageFile != null
//                               ? Image.file(
//                                   _imageFile!,
//                                   fit: BoxFit.cover,
//                                   width: 150,
//                                   height: 150,
//                                 )
//                               : Image.network(
//                                   user?.avatar ?? '',
//                                   fit: BoxFit.cover,
//                                   width: 150,
//                                   height: 150,
//                                 ),
//                         ),
//                         Positioned(
//                           bottom: 8,
//                           right: 8,
//                           child: _imageFile != null
//                               ? CustomCard(
//                                   onTap: () {
//                                     setState(() {
//                                       _imageFile = null;
//                                     });
//                                   },
//                                   padding: const EdgeInsets.all(4),
//                                   backgroundColor: Colors.red,
//                                   child: const Icon(
//                                     Icons.close,
//                                     size: 18,
//                                     color: Colors.white,
//                                   ),
//                                 )
//                               : CustomCard(
//                                   onTap: _pickImage,
//                                   padding: const EdgeInsets.all(6),
//                                   backgroundColor: AppColor.primary,
//                                   child: const Icon(
//                                     Icons.camera_enhance,
//                                     size: 14,
//                                     color: Colors.white,
//                                   ),
//                                 ),
//                         )
//                       ],
//                     ),
//                     const SizedBox(height: 32),
//                     Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Text(
//                           'Name',
//                           style: theme.textTheme.titleSmall?.copyWith(
//                             color: Colors.grey,
//                           ),
//                         ),
//                         const SizedBox(height: 4),
//                         TextFormField(
//                           controller: _nameController,
//                         ),
//                         const SizedBox(height: 16),
//                         Text(
//                           'Email',
//                           style: theme.textTheme.titleSmall?.copyWith(
//                             color: Colors.grey,
//                           ),
//                         ),
//                         const SizedBox(height: 4),
//                         TextFormField(
//                           controller: _emailController,
//                         ),
//                         const SizedBox(height: 16),
//                         Text(
//                           'Phone',
//                           style: theme.textTheme.titleSmall?.copyWith(
//                             color: Colors.grey,
//                           ),
//                         ),
//                         const SizedBox(height: 4),
//                         TextFormField(
//                           controller: _phoneController,
//                         ),
//                         const SizedBox(height: 16),
//                         Text(
//                           'Address',
//                           style: theme.textTheme.titleSmall?.copyWith(
//                             color: Colors.grey,
//                           ),
//                         ),
//                         const SizedBox(height: 4),
//                         TextFormField(
//                           maxLines: 5,
//                           controller: _addressController,
//                         ),
//                       ],
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           ),
//           ValueListenableBuilder<bool>(
//             valueListenable: _isSaveEnabled,
//             builder: (context, isEnabled, child) {
//               return ProfileSaveButton(
//                 onPressed: (isEnabled || _imageFile != null)
//                     ? () => saveProfile(isEnabled)
//                     : null,
//               );
//             },
//           ),
//         ],
//       ),
//     );
//   }
// }
