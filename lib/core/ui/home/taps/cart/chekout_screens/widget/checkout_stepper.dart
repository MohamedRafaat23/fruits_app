import 'package:dotted_line/dotted_line.dart';
import 'package:flutter/material.dart';

class CheckoutStepper extends StatefulWidget {
final int currentStep;
  const CheckoutStepper({super.key, required this.currentStep});

  @override
  State<CheckoutStepper> createState() => _CheckoutStepperState();
}

class _CheckoutStepperState extends State<CheckoutStepper> {
  final List<String> steps = [
    'Delivery Time',
    'Delivery Address',
    'Payment',
  
  ];
 

  @override
  Widget build(BuildContext context) {
    
    return Row(
      children: List.generate(
        steps.length * 2 - 1,
        (index) {
          /// دائرة (Step)
          if (index.isEven) {
            //stepIndex is an even numbrt(0 ,2 ,4 )
            final int stepIndex = index ~/ 2;

            final bool isActive = widget.currentStep == stepIndex;
            final bool isCompleted = widget.currentStep > stepIndex;

            return Expanded(
              child: Column(
                children: [
                  /// 🔥 الدائرة المضبوطة بالزبط زي التصميم
                  Container(
                    width: 22,
                    height: 22,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: isCompleted
                          ? const Color(0xff204F38)
                          : Colors.transparent,
                      border: Border.all(
                        color: isCompleted
                            ? const Color(0xff204F38)
                            : isActive
                                ? const Color(0xff204F38)
                                : Colors.grey.shade400,
                        width: isCompleted ? 0 : 2,
                      ),
                    ),
                    child: Center(
                      child: isCompleted
                          ? const Icon(Icons.check,
                              color: Colors.white, size: 14)
                          : Container(
                              width: 8,
                              height: 8,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: isActive
                                    ? const Color(0xff204F38)
                                    : Colors.transparent,
                              ),
                            ),
                    ),
                  ),
                  Text(
                    steps[stepIndex],
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 12,
                      color:
                          isActive ? const Color(0xff204F38) : Colors.grey[500],
                      fontWeight:
                          isActive ? FontWeight.bold : FontWeight.normal,
                    ),
                  )
                ],
              ),
            );
          }
          return Expanded(child: DottedLine());
        },
      ),
    );
  }
}
