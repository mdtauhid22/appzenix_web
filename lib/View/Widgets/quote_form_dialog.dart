import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import '../AppProvider/app_provider.dart';


class QuoteFormDialog extends StatelessWidget {
  const QuoteFormDialog({super.key});

  @override
  Widget build(BuildContext context) {
    final appProvider = Provider.of<AppProvider>(context);

    return Dialog(
      backgroundColor: const Color(0xff1A1F3A),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Container(
        width: 500,
        padding: const EdgeInsets.all(30),
        child: Form(
          key: appProvider.quoteFormKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                "Request a Quote",
                style: GoogleFonts.montserrat(
                  color: Colors.white,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 20),

              _buildFormField(
                controller: appProvider.quoteControllers['name']!,
                label: "Full Name",
                validator: (value) => value!.isEmpty ? "Please enter your name" : null,
              ),

              const SizedBox(height: 15),

              _buildFormField(
                controller: appProvider.quoteControllers['email']!,
                label: "Email Address",
                validator: (value) {
                  if (value!.isEmpty) return "Please enter your email";
                  if (!value.contains('@')) return "Invalid email";
                  return null;
                },
              ),

              const SizedBox(height: 15),

              _buildFormField(
                controller: appProvider.quoteControllers['company']!,
                label: "Company Name",
                validator: (value) => value!.isEmpty ? "Please enter company name" : null,
              ),

              const SizedBox(height: 15),

              _buildFormField(
                controller: appProvider.quoteControllers['budget']!,
                label: "Budget Range",
                validator: (value) => value!.isEmpty ? "Please enter budget" : null,
              ),

              const SizedBox(height: 15),

              _buildFormField(
                controller: appProvider.quoteControllers['timeline']!,
                label: "Expected Timeline",
                validator: (value) => value!.isEmpty ? "Please enter timeline" : null,
              ),

              const SizedBox(height: 15),

              _buildFormField(
                controller: appProvider.quoteControllers['requirements']!,
                label: "Project Requirements",
                maxLines: 3,
                validator: (value) => value!.isEmpty ? "Please describe your project" : null,
              ),

              const SizedBox(height: 25),

              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => Navigator.pop(context),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: Colors.white70,
                        side: BorderSide(color: Colors.white.withOpacity(0.2)),
                        padding: const EdgeInsets.symmetric(vertical: 12),
                      ),
                      child: const Text("Cancel"),
                    ),
                  ),
                  const SizedBox(width: 15),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () async {
                        if (await appProvider.submitQuoteForm()) {
                          Navigator.pop(context);
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text("Quote request sent successfully!"),
                              backgroundColor: Colors.green,
                            ),
                          );
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blueAccent,
                        padding: const EdgeInsets.symmetric(vertical: 12),
                      ),
                      child: appProvider.isLoading
                          ? const SizedBox(
                        height: 20,
                        width: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Colors.white,
                        ),
                      )
                          : const Text("Submit Request"),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFormField({
    required TextEditingController controller,
    required String label,
    required String? Function(String?) validator,
    int maxLines = 1,
  }) {
    return TextFormField(
      controller: controller,
      validator: validator,
      maxLines: maxLines,
      style: const TextStyle(color: Colors.white),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: GoogleFonts.montserrat(color: Colors.white60),
        filled: true,
        fillColor: Colors.white.withOpacity(0.05),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.white.withOpacity(0.1)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Colors.blueAccent),
        ),
      ),
    );
  }
}