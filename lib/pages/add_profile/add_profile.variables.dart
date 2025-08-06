import 'package:flutter/material.dart';
import 'package:get/get.dart';

mixin AddProfileVariables {
  TextStyle labelTextStyle = TextStyle(
    color: Color(0xFFA4A4A4),
    fontSize: 14,
    fontWeight: FontWeight.w500,
  );
  List<String> businessTypeItems = [
    "Agriculture",
    "Manufacturing",
    "Service",
    "Other",
  ];
  GlobalKey<FormState> formKey = GlobalKey<FormState>();
  TextEditingController nameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController phoneController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController brandNameController = TextEditingController();
  TextEditingController productDetailsController = TextEditingController();
  RxBool isBusiness = false.obs;
  GlobalKey<FormState> businessFormKey = GlobalKey<FormState>();
  TextEditingController companyNameController = TextEditingController();
  TextEditingController companyAddressController = TextEditingController();
  TextEditingController companyGstController = TextEditingController();
  TextEditingController businessTypeController = TextEditingController();
}
