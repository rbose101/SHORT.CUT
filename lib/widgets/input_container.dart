import 'package:custom_url_shortner/api/api.dart';
import 'package:custom_url_shortner/components/constants.dart';
import 'package:flutter/material.dart';
import 'package:responsive_builder/responsive_builder.dart';

class InputContainer extends StatefulWidget {
  final TextEditingController controller;
  final Function(String) onShorten;
  const InputContainer({
    super.key,
    required this.controller,
    required this.onShorten,
  });

  @override
  State<InputContainer> createState() => _InputContainerState();
}

class _InputContainerState extends State<InputContainer> {
  bool isLoading = false;

  Future<void> _submitUrl() async {
    final text = widget.controller.text.trim();
    if (text.isEmpty || isLoading) return;

    setState(() => isLoading = true);
    try {
      final String? newUrl = await urlGenerator(text);
      if (!mounted) return;

      if (newUrl != null) {
        widget.onShorten(newUrl);
      } else {
        _showMessage("Could not shorten the URL. Please try again.");
      }
    } catch (e) {
      if (!mounted) return;
      _showMessage("Something went wrong. Please try again.");
    } finally {
      if (mounted) setState(() => isLoading = false);
    }
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), duration: const Duration(seconds: 2)),
    );
  }

  Widget _shortenButton({required double height, required double fontSize}) {
    return SizedBox(
      width: double.infinity,
      height: height,
      child: ElevatedButton(
        onPressed: isLoading ? null : _submitUrl,
        style: ButtonStyle(
          backgroundColor: WidgetStatePropertyAll(Colors.blueAccent),
          shape: WidgetStatePropertyAll(
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          ),
        ),
        child: isLoading
            ? SizedBox(
                height: height * 0.5,
                width: height * 0.5,
                child: const CircularProgressIndicator(
                  color: Colors.white,
                  strokeWidth: 2,
                ),
              )
            : Text(
                "Shorten",
                style: TextStyle(color: Colors.white, fontSize: fontSize),
              ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ScreenTypeLayout.builder(
      mobile: (p0) => mobileInputContainer(widget.controller),
      desktop: (p0) => desktopInputContainer(widget.controller),
      tablet: (p0) => desktopInputContainer(widget.controller),
    );
  }

  Widget desktopInputContainer(TextEditingController controller) {
    return Container(
      padding: const EdgeInsets.all(20),
      width: w! * 0.8,
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: const [
          BoxShadow(blurRadius: 10, color: Colors.black45, spreadRadius: 1),
        ],
        borderRadius: BorderRadius.circular(10),
      ),
      child: Center(
        child: Column(
          children: [
            Text(
              "Shorten Your Long Links",
              style: TextStyle(
                fontSize: w! * 0.05,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: w! * 0.03),
            SizedBox(
              child: TextField(
                controller: controller,
                decoration: InputDecoration(
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  border: ShapedInputBorder(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadiusGeometry.circular(10),
                    ),
                  ),
                  hintText: "Enter The URL",
                  hintStyle: const TextStyle(wordSpacing: 0.1),
                ),
              ),
            ),
            SizedBox(height: w! * 0.025),
            _shortenButton(height: w! * 0.05, fontSize: w! * 0.02),
          ],
        ),
      ),
    );
  }

  Widget mobileInputContainer(TextEditingController controller) {
    return Container(
      padding: const EdgeInsets.all(10),
      width: w! * 0.8,
      decoration: BoxDecoration(
        color: boxColor,
        boxShadow: const [
          BoxShadow(blurRadius: 10, color: Colors.black45, spreadRadius: 1),
        ],
        borderRadius: BorderRadius.circular(10),
      ),
      child: Center(
        child: Column(
          children: [
            Text(
              "Shorten Your Long Links",
              style: TextStyle(
                fontSize: w! * 0.05,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: w! * 0.03),
            SizedBox(
              child: TextField(
                controller: controller,
                decoration: InputDecoration(
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  border: ShapedInputBorder(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadiusGeometry.circular(10),
                    ),
                  ),
                  hintText: "Enter The URL",
                  hintStyle: const TextStyle(wordSpacing: 0.1),
                ),
              ),
            ),
            SizedBox(height: w! * 0.03),
            _shortenButton(height: w! * 0.08, fontSize: w! * 0.03),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
