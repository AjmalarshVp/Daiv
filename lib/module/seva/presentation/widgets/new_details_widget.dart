import 'package:flutter/material.dart';
import 'package:daiv/utils/common_widgets/custom_button.dart';
import 'custom_text_field.dart';
import 'custom_dropdown_field.dart';

class NewDetailsWidget extends StatefulWidget {
  @override
  _NewDetailsWidgetState createState() => _NewDetailsWidgetState();
}

class _NewDetailsWidgetState extends State<NewDetailsWidget> {
  List<Widget> detailsContainers = [];
  final int maxContainers = 5;

  @override
  void initState() {
    super.initState();
    // Initialize with one container
    detailsContainers.add(buildDetailsContainer());
  }

  Widget buildDetailsContainer() {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 16.0,
        vertical: 8.0,
      ),
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.3),
            spreadRadius: 2,
            blurRadius: 8,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CustomTextField(
            label: 'Name',
            isRequired: true,
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'Name is required';
              }
              return null;
            },
          ),
          CustomTextField(
            label: 'Gotra',
          ),
          CustomDropdownField(
            label: 'Rashi',
            items: ['Aries', 'Taurus', 'Gemini', 'Cancer'],
            onChanged: (value) {},
          ),
          CustomDropdownField(
            label: 'Nakshatra',
            items: ['Ashwini', 'Bharani', 'Krittika', 'Rohini'],
            onChanged: (value) {},
          ),
        ],
      ),
    );
  }

  void addNewContainer() {
    if (detailsContainers.length < maxContainers) {
      setState(() {


        detailsContainers.add(buildDetailsContainer());
      });
    } else {


      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('You can only add up to $maxContainers people')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [


            ...detailsContainers,
            if (detailsContainers.length < maxContainers)
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Maximum 5 people can be added',
                    style: TextStyle(
                      fontSize: 13,
                      color: Colors.grey,
                    ),
                  ),
                  GestureDetector(
                    onTap: addNewContainer,
                    child: Text(
                      '+add more',
                      style: TextStyle(
                        color: Color(0xFFA06329),
                        decoration: TextDecoration.underline,
                        decorationColor: Color(0xFFA06329),
                        decorationStyle: TextDecorationStyle.solid,
                        decorationThickness: 2,
                      ),
                    ),
                  ),
                ],
              ),

            SizedBox(height: 16),
            CustomTextField(
              label: 'Please enter your address for the prasad',
              isRequired: true,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Address is required';
                }
                return null;
              },
            ),
            SizedBox(height: 8),
            PhoneNumberField(
              label: 'Phone Number',
              isRequired: true,
              keyboardType: TextInputType.phone,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Phone number is required';
                } else if (value.length != 10) {
                  return 'Phone number must be exactly 10 digits';
                }
                return null;
              },
            ),
            SizedBox(height: 8),
            Text(
              'Video of the seva will be sent to this whatsapp number',
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
            SizedBox(height: 32),



            Padding(
              padding: EdgeInsets.all(0),
              child: CommonElevatedButton(
                label: 'Submit',
                color: Colors.white,
                width: MediaQuery.of(context).size.width,
                height: 50,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
