import 'package:flutter/material.dart';
import 'package:property_management/core/utils/constants_seedra.dart';
import 'package:property_management/core1/utils/size_utils.dart';
import 'package:property_management/features/home/presentation/views/widgets/list_view_office_item_home.dart';
import 'package:property_management/features/office/data/model/office_model.dart';
import 'package:property_management/features/office/presentation/views/office_details_page.dart';

class ListViewHomeOfficesSection extends StatelessWidget {
  const ListViewHomeOfficesSection({super.key, required this.data});
  final List<OfficeModel> data;

  @override
  Widget build(BuildContext context) {
    final itemWidth = MediaQuery.of(context).size.width * 0.8;
    final itemHeight = MediaQuery.of(context).size.height * 0.15;
    return Container(
      color: shadowColor!.withOpacity(0.05),
      height: itemHeight + 10.h,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: data.length,
        itemBuilder: (context, index) {
          final office = data[index];
          return InkWell(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) {
                    return OfficeDetailsPage(id: office.id);
                  },
                ),
              );
            },
            child: ListViewOfficeItemHome(
              itemWidth: itemWidth,
              itemHeight: itemHeight,
              image: office.image,
              city: office.city.name,
              followersCount: office.followersCount,
              officeName: office.name,
              rate: office.rate,
              state: office.city.state,
            ),
          );
        },
      ),
    );
  }
}
