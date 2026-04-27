import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import '/path.dart';

class HomeDrawer extends StatelessWidget {
  const HomeDrawer({super.key, required this.cubit, required this.state, required this.version});

  final HomeCubit cubit;
  final HomeState state;
  final String version;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);

    return Drawer(
      backgroundColor: ColorConstant.tealBlue.withOpacity(0.8),
      child: ListView(
        children: [
          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: IconButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              icon: Icon(Icons.close, color: ColorConstant.shadesWhite, size: 30),
            ),
            title: Text(
              "Main Menu",
              style: FontFamilyConstant.primaryFont.copyWith(
                fontWeight: FontWeight.w500,
                fontSize: ScaleSize.getAdjustedFontSize(context, 20),
                color: ColorConstant.shadesWhite,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: Row(
              children: [
                Container(
                  width: size.width * 0.2,
                  height: size.width * 0.2,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: AlignmentGeometry.topRight,
                      end: AlignmentGeometry.bottomLeft,
                      colors: [ColorConstant.shadesWhite, ColorConstant.tealBlue],
                    ),
                    shape: BoxShape.circle,
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(4.0),
                    child: CircleAvatar(
                      backgroundColor: ColorConstant.shadesWhite,
                      child: ClipOval(
                        child: CachedNetworkImage(
                          imageUrl: state.data.authModel?.profilePicture ?? "",
                          placeholder: (context, url) => Icon(Icons.person),
                          errorWidget: (context, url, error) => Icon(Icons.person),
                          width: double.infinity,
                          height: double.infinity,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 10),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Welcome Back",
                      style: FontFamilyConstant.primaryFont.copyWith(
                        fontSize: ScaleSize.getAdjustedFontSize(context, 18),
                        fontWeight: FontWeight.w500,
                        color: ColorConstant.shadesWhite,
                      ),
                    ),
                    Row(
                      children: [
                        Icon(Icons.circle, color: ColorConstant.oceanGreen, size: 15),
                        SizedBox(width: 5),
                        Text(
                          "Online",
                          style: FontFamilyConstant.primaryFont.copyWith(
                            fontSize: ScaleSize.getAdjustedFontSize(context, 14),
                            fontWeight: FontWeight.w300,
                            color: ColorConstant.shadesWhite,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
          ListTile(
            contentPadding: EdgeInsets.symmetric(horizontal: 14.0),
            leading: SvgPicture.asset("assets/icons/ic_bell.svg", color: ColorConstant.shadesWhite),
            title: Text(
              "Notifications",
              style: FontFamilyConstant.primaryFont.copyWith(
                fontSize: ScaleSize.getAdjustedFontSize(context, 14),
                fontWeight: FontWeight.w600,
                color: ColorConstant.shadesWhite,
              ),
            ),
            onTap: () {},
          ),
          ListTile(
            contentPadding: EdgeInsets.symmetric(horizontal: 10.0),
            leading: SvgPicture.asset(
              "assets/icons/ic_merchant.svg",
              color: ColorConstant.shadesWhite,
            ),
            title: Text(
              "Merchant Nearby",
              style: FontFamilyConstant.primaryFont.copyWith(
                fontSize: ScaleSize.getAdjustedFontSize(context, 14),
                fontWeight: FontWeight.w600,
                color: ColorConstant.shadesWhite,
              ),
            ),
            onTap: () {},
          ),
          ListTile(
            contentPadding: EdgeInsets.symmetric(horizontal: 10.0),
            leading: SvgPicture.asset(
              "assets/icons/ic_job_active_drawer.svg",
              color: ColorConstant.shadesWhite,
            ),
            title: Text(
              "Job Active",
              style: FontFamilyConstant.primaryFont.copyWith(
                fontSize: ScaleSize.getAdjustedFontSize(context, 14),
                fontWeight: FontWeight.w600,
                color: ColorConstant.shadesWhite,
              ),
            ),
            onTap: () {},
          ),
          ListTile(
            contentPadding: EdgeInsets.symmetric(horizontal: 8.0),
            leading: SvgPicture.asset(
              "assets/icons/ic_job_done.svg",
              color: ColorConstant.shadesWhite,
            ),
            title: Text(
              "Job Done",
              style: FontFamilyConstant.primaryFont.copyWith(
                fontSize: ScaleSize.getAdjustedFontSize(context, 14),
                fontWeight: FontWeight.w600,
                color: ColorConstant.shadesWhite,
              ),
            ),
            onTap: () {},
          ),
          ListTile(
            contentPadding: EdgeInsets.symmetric(horizontal: 8.0),
            leading: SvgPicture.asset(
              "assets/icons/ic_attendance.svg",
              color: ColorConstant.shadesWhite,
            ),
            title: Text(
              "Attendance",
              style: FontFamilyConstant.primaryFont.copyWith(
                fontSize: ScaleSize.getAdjustedFontSize(context, 14),
                fontWeight: FontWeight.w600,
                color: ColorConstant.shadesWhite,
              ),
            ),
            onTap: () {},
          ),
          ListTile(
            contentPadding: EdgeInsets.symmetric(horizontal: 8.0),
            leading: SvgPicture.asset(
              "assets/icons/ic_inventory.svg",
              color: ColorConstant.shadesWhite,
            ),
            title: Text(
              "Inventory",
              style: FontFamilyConstant.primaryFont.copyWith(
                fontSize: ScaleSize.getAdjustedFontSize(context, 14),
                fontWeight: FontWeight.w600,
                color: ColorConstant.shadesWhite,
              ),
            ),
            onTap: () {},
          ),
          Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
              child: Container(
                width: size.width,
                decoration: BoxDecoration(
                  border: Border.all(color: ColorConstant.shadesWhite.withOpacity(0.3)),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Padding(
                  padding: EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Version Info",
                        style: FontFamilyConstant.primaryFont.copyWith(
                          fontWeight: FontWeight.w800,
                          fontSize: ScaleSize.getAdjustedFontSize(context, 16),
                          color: ColorConstant.shadesWhite,
                        ),
                      ),
                      Text(
                        "App Versi : $version",
                        style: FontFamilyConstant.primaryFont.copyWith(
                          fontWeight: FontWeight.w500,
                          fontSize: ScaleSize.getAdjustedFontSize(context, 14),
                          color: ColorConstant.shadesWhite,
                        ),
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Icon(Icons.copyright, color: ColorConstant.shadesWhite, size: 15),
                              SizedBox(width: 5),
                              Text(
                                "${DateTime.now().year} BPL.",
                                style: FontFamilyConstant.primaryFont.copyWith(
                                  fontSize: ScaleSize.getAdjustedFontSize(context, 12),
                                  color: ColorConstant.shadesWhite,
                                ),
                              ),
                            ],
                          ),
                          InkWell(
                            onTap: () async {},
                            child: Text(
                              "Feedback & Support",
                              style: FontFamilyConstant.primaryFont.copyWith(
                                fontSize: ScaleSize.getAdjustedFontSize(context, 12),
                                color: ColorConstant.shadesWhite,
                                fontWeight: FontWeight.w500,
                                decoration: TextDecoration.underline,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
