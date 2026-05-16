import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:microvibe/app/router/route_paths.dart';
import 'package:microvibe/core/utils/assets_loader_utils.dart';
import 'package:remixicon/remixicon.dart';

class ProvinceSelectionPage extends StatefulWidget {
  const ProvinceSelectionPage({super.key});

  @override
  State<ProvinceSelectionPage> createState() => _ProvinceSelectionPageState();
}

class _ProvinceSelectionPageState extends State<ProvinceSelectionPage> {
  List<String> _provinces = [];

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
    final list = (data['provinces'] as List)
        .map((e) => e['name'] as String)
        .toList();
    if (mounted) setState(() => _provinces = list);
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
          '选择省份',
          style: TextStyle(
            color: Colors.black,
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: true,
      ),
      body: _provinces.isEmpty
          ? const Center(child: CircularProgressIndicator())
          : ListView.builder(
              itemCount: _provinces.length,
              itemBuilder: (context, index) {
                final province = _provinces[index];
                return InkWell(
                  onTap: () async {
                    final city = await context.push<String>(
                      '${RoutePaths.selectCity.path}/$province',
                    );
                    if (city != null && context.mounted) {
                      Navigator.pop(context, {
                        'province': province,
                        'city': city,
                      });
                    }
                  },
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
                    child: Row(
                      children: [
                        Text(
                          province,
                          style: const TextStyle(
                            fontSize: 16,
                            color: Colors.black,
                          ),
                        ),
                        const Spacer(),
                        Icon(
                          Remix.arrow_right_s_line,
                          color: Colors.grey,
                          size: 20.sp,
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }
}
