import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../core/theme/app_color.dart';
import '../../features/auth/bloc/remeber_cubit.dart';

class CustomCheckBox extends StatefulWidget {
  const CustomCheckBox({super.key});

  @override
  State<CustomCheckBox> createState() => _CustomCheckBoxState();
}

class _CustomCheckBoxState extends State<CustomCheckBox> {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<RemeberCubit, bool>(
      builder: (context, isChecked) {
        return Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Checkbox(
              materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
              value: isChecked,
              onChanged: (bool? newValue) {
                context.read<RemeberCubit>().updateRemeber(newValue ?? false);
              },
            ),
            Text(
              'Remember Me',
              style: GoogleFonts.sen().copyWith(
                color: AppColors.grey,
                fontSize: 13,
              ),
            ),
          ],
        );
      },
    );
  }
}
