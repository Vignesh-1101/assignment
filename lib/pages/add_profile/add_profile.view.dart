import 'package:animate_do/animate_do.dart';
import 'package:assignement/constants/app.paths.dart';
import 'package:assignement/pages/add_profile/add_profile.cotroller.dart';
import 'package:assignement/widgets/common_background.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AddProfileView extends GetResponsiveView<AddProfileController> {
  AddProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CommonBackground(
        body: SafeArea(
          child: LayoutBuilder(
            builder: (context, constraints) {
              return SingleChildScrollView(
                child: ConstrainedBox(
                  constraints: BoxConstraints(minHeight: constraints.maxHeight),
                  child: IntrinsicHeight(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Form(
                        key: controller.formKey,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const SizedBox(height: 20),
                            const Text(
                              'Profile',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 24,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const SizedBox(height: 30),
                            _buildGradientTextField(
                              "Name",
                              controller.nameController,
                            ),
                            _buildGradientTextField(
                              "Brand Name",
                              controller.brandNameController,
                            ),
                            _buildGradientTextField(
                              "Email",
                              controller.emailController,
                            ),
                            _buildGradientTextField(
                              "Product Details",
                              controller.productDetailsController,
                            ),
                            const SizedBox(height: 20),
                            Obx(() {
                              return Row(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Expanded(
                                    child: Text(
                                      "Are you a registered business or organization?",
                                      style: TextStyle(
                                        color: controller.labelTextStyle.color,
                                        fontSize: 14,
                                      ),
                                    ),
                                  ),
                                  Checkbox(
                                    value: controller.isBusiness.value,
                                    onChanged:
                                        (value) =>
                                            controller.isBusiness.value =
                                                value ?? false,
                                    activeColor: Colors.green,
                                  ),
                                ],
                              );
                            }),
                            const SizedBox(height: 20),
                            Obx(
                              () =>
                                  controller.isBusiness.value
                                      ? FadeInUp(
                                        delay: const Duration(
                                          milliseconds: 100,
                                        ),
                                        duration: const Duration(
                                          milliseconds: 200,
                                        ),
                                        child: Form(
                                          key: controller.businessFormKey,
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              _buildGradientTextField(
                                                "Company Name",
                                                controller
                                                    .companyNameController,
                                              ),
                                              _buildGradientTextField(
                                                "Company Address",
                                                controller
                                                    .companyAddressController,
                                              ),
                                              _buildGradientTextField(
                                                "Company GST",
                                                controller.companyGstController,
                                              ),
                                              _buildDropdownField(
                                                "What type of industry is your company",
                                                controller.businessTypeItems,
                                              ),
                                            ],
                                          ),
                                        ),
                                      )
                                      : const SizedBox.shrink(),
                            ),
                            const Spacer(), // Pushes button to bottom
                            const SizedBox(height: 20),
                            SizedBox(
                              height: 55,
                              width: double.infinity,
                              child: ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  padding: EdgeInsets.zero,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(16),
                                  ),
                                  backgroundColor: Colors.transparent,
                                  shadowColor: Colors.transparent,
                                ),
                                onPressed: () {
                                  final isPersonalValid =
                                      controller.formKey.currentState
                                          ?.validate() ??
                                      false;
                                  final isBusinessValid =
                                      !controller.isBusiness.value ||
                                      (controller.businessFormKey.currentState
                                              ?.validate() ??
                                          false);

                                  // if (isPersonalValid && isBusinessValid) {
                                  Get.toNamed(AppPaths.homePage);
                                  // }
                                },
                                child: Ink(
                                  decoration: BoxDecoration(
                                    gradient: const LinearGradient(
                                      colors: [
                                        Color(0xFF9D4EDD),
                                        Color(0xFFEA517C),
                                      ],
                                    ),
                                    borderRadius: BorderRadius.circular(16),
                                  ),
                                  child: const Center(
                                    child: Text(
                                      'Continue',
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 18,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(height: 20),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  /// Helper to build text fields with label
  // Widget _buildGradientTextField(String label, TextEditingController controller) {
  //   return Column(
  //     crossAxisAlignment: CrossAxisAlignment.start,
  //     children: [
  //       Text(label, style: this.controller.labelTextStyle),
  //       Padding(
  //         padding: const EdgeInsets.symmetric(vertical: 10),
  //         child: TextFormField(
  //           controller: controller,
  //           style: const TextStyle(color: Colors.white),
  //           decoration: InputDecoration(
  //             hintText: 'Enter your $label'.toLowerCase(),
  //             filled: true,
  //             fillColor: this.controller.textFieldColor,
  //             border: const OutlineInputBorder(
  //               borderSide: BorderSide(color: Colors.white),
  //             ),
  //           ),
  //         ),
  //       ),
  //       const SizedBox(height: 10),
  //     ],
  //   );
  // }

  Widget _buildGradientTextField(
    String label,
    TextEditingController controller,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: this.controller.labelTextStyle),
        const SizedBox(height: 10),
        Container(
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Color.fromARGB(255, 79, 79, 80),
                Color.fromARGB(255, 16, 15, 15),
              ],
            ),
            borderRadius: BorderRadius.circular(12),
          ),
          child: TextFormField(
            controller: controller,
            style: const TextStyle(color: Colors.white),
            validator: (value) {
              if (value == null || value.trim().isEmpty) {
                return "$label is required";
              }
              if (label == "Email" && !GetUtils.isEmail(value.trim())) {
                return "Enter a valid email";
              }
              if (label == "Company GST" && this.controller.isBusiness.value) {
                if (!RegExp(
                  r"^[0-9]{2}[A-Z]{5}[0-9]{4}[A-Z]{1}[1-9A-Z]{1}Z[0-9A-Z]{1}$",
                ).hasMatch(value)) {
                  return "Enter valid GST number";
                }
              }
              return null;
            },
            decoration: InputDecoration(
              hintText: 'Enter your $label'.toLowerCase(),
              hintStyle: const TextStyle(color: Colors.white70),
              filled: true,
              fillColor: Colors.transparent,
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 14,
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide.none,
              ),
            ),
          ),
        ),
        const SizedBox(height: 16),
      ],
    );
  }

  /// Helper to build dropdown field
  Widget _buildDropdownField(String label, List<String> items) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: controller.labelTextStyle),
        const SizedBox(height: 10),
        Container(
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Color.fromARGB(255, 79, 79, 80),
                Color.fromARGB(255, 16, 15, 15),
              ],
            ),
            borderRadius: BorderRadius.circular(12),
          ),
          child: DropdownButtonFormField<String>(
            validator: (value) {
              if (controller.isBusiness.value &&
                  (value == null || value.isEmpty)) {
                return 'Please select a business type';
              }
              return null;
            },
            decoration: InputDecoration(
              hintText: "Select your business type",
              hintStyle: const TextStyle(color: Colors.white70),
              filled: true,
              fillColor: Colors.transparent,
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 14,
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide.none,
              ),
            ),
            dropdownColor: const Color.fromARGB(255, 16, 15, 15),
            iconEnabledColor: Colors.white,
            style: const TextStyle(color: Colors.white),
            items:
                items
                    .map(
                      (e) => DropdownMenuItem<String>(
                        value: e,
                        child: Text(
                          e,
                          style: const TextStyle(color: Colors.white),
                        ),
                      ),
                    )
                    .toList(),
            onChanged: (value) {
              controller.businessTypeController.text = value ?? '';
            },
          ),
        ),
      ],
    );
  }
}
