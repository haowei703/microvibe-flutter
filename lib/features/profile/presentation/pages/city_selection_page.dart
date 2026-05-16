import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:microvibe/core/utils/assets_loader_utils.dart';
import 'package:remixicon/remixicon.dart';

class CitySelectionPage extends StatefulWidget {
  final String province;

  const CitySelectionPage({super.key, required this.province});

  @override
  State<CitySelectionPage> createState() => _CitySelectionPageState();
}

class _CitySelectionPageState extends State<CitySelectionPage> {
  List<String> _cities = [];

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final data = await AssetsLoaderUtils.load<Map<String, dynamic>>(
      'assets/jsons/china_regions.json',
      (json) => json,
    );
    final provinces = data['provinces'] as List;
    final match = provinces.firstWhere(
      (e) => e['name'] == widget.province,
      orElse: () => null,
    );
    final cities = match != null
        ? (match['cities'] as List).map((e) => e as String).toList()
        : <String>[];
    if (mounted) setState(() => _cities = cities);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Remix.arrow_left_line, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          '选择城市',
          style: TextStyle(
            color: Colors.black,
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: true,
      ),
      body: _cities.isEmpty
          ? const Center(child: CircularProgressIndicator())
          : ListView.builder(
              itemCount: _cities.length,
              itemBuilder: (context, index) {
                final city = _cities[index];
                return InkWell(
                  onTap: () => Navigator.pop(context, city),
                  child: Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 16.w,
                      vertical: 16.h,
                    ),
                    decoration: const BoxDecoration(
                      border: Border(
                        bottom: BorderSide(color: Color(0xFFF0F0F0), width: 1),
                      ),
                    ),
                    child: Text(
                      city,
                      style: const TextStyle(fontSize: 16, color: Colors.black),
                    ),
                  ),
                );
              },
            ),
    );
  }
}
