
import 'package:ehr_app/core/design_system/app_theme.dart';
import 'package:ehr_app/utils/locale_helper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ehr_app/core/design_system/responsive_helper.dart';
import 'package:ehr_app/cubits/surgeries/surgeries_cubit.dart';
import 'package:ehr_app/home/doctor/pages/medical_history/surgeries/widgets/surgery_card_widget.dart';
import 'package:ehr_app/home/doctor/pages/medical_history/surgeries/pages/add_surgery_page.dart';

class DoctorSurgeriesPage extends StatefulWidget {
  final String doctorId;

  const DoctorSurgeriesPage({super.key, required this.doctorId});

  @override
  State<DoctorSurgeriesPage> createState() => _DoctorSurgeriesPageState();
}

class _DoctorSurgeriesPageState extends State<DoctorSurgeriesPage>
    with AutomaticKeepAliveClientMixin {
  final TextEditingController _searchController =
      TextEditingController();
  final ScrollController _scrollController = ScrollController();
  late Responsive resp;

  @override
  void initState() {
    super.initState();
    context.read<SurgeriesCubit>().loadForDoctor();
  }

  @override
  void dispose() {
    _searchController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    resp = Responsive(context);

    return Directionality(
      textDirection: LocaleHelper.getTextDirection(),
      child: Scaffold(
        floatingActionButton: _AddSurgeryButton(
          resp: resp,
          onTap: () async {
            final surgeriesCubit = context.read<SurgeriesCubit>(); 

            await Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => BlocProvider.value(
                  value: surgeriesCubit, 
                  child: AddSurgeryPage(
                    doctorId: widget.doctorId,
                  ),
                ),
              ),
            );

            context.read<SurgeriesCubit>().loadForDoctor();
          },
        ),
        body: BlocBuilder<SurgeriesCubit, SurgeriesState>(
          builder: (context, state) {
            if (state is SurgeriesLoading) {
              return const Center(
                  child: CircularProgressIndicator());
            }

            if (state is SurgeriesError) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.error_outline,
                        size: 48, color: Colors.red),
                    const SizedBox(height: 12),
                    Text(LocaleHelper.tr(state.message)),
                    const SizedBox(height: 16),
                    ElevatedButton(
                      onPressed: () => context
                          .read<SurgeriesCubit>()
                          .loadForDoctor(),
                      child: const Text('Retry'),
                    ),
                  ],
                ),
              );
            }

            if (state is! SurgeriesLoaded) {
              return const SizedBox();
            }

            final filtered = state.filtered;

            return Column(
              children: [


Padding(
  padding: EdgeInsets.fromLTRB(
    resp.w(16),
    resp.h(4),
    resp.w(16),
    resp.h(12),
  ),
  child: SizedBox(
    height: resp.h(42),
    child: TextField(
      controller: _searchController,
      onChanged: (q) => context
          .read<SurgeriesCubit>()
          .search(q),
      decoration: InputDecoration(
        hintText: LocaleHelper.tr("searchByName"),
        prefixIcon: Icon(Icons.search, size: resp.sp(20)),
        filled: true,
        fillColor: Colors.grey.shade200,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(resp.w(12)),
          borderSide: BorderSide.none,
        ),
        contentPadding: EdgeInsets.symmetric(
          vertical: 0,
          horizontal: resp.w(12),
        ),
      ),
      style: TextStyle(fontSize: resp.sp(14)),
    ),
  ),
),






                // Padding(
                //   padding: EdgeInsets.fromLTRB(resp.w(16),
                //       resp.h(4), resp.w(16), resp.h(12)),
                //   child: Container(
                //     height: resp.h(42),
                //     decoration: BoxDecoration(
                //       color: Colors.grey.shade200,
                //       borderRadius:
                //           BorderRadius.circular(resp.w(12)),
                //       border:
                //           Border.all(color: Colors.grey.shade400),
                //     ),
                //     child: Center(
                //       child: TextField(
                //         controller: _searchController,
                //         onChanged: (q) => context
                //             .read<SurgeriesCubit>()
                //             .search(q),
                //         decoration: InputDecoration(
                //           hintText:
                //               LocaleHelper.tr("searchByName"),
                //           prefixIcon: Icon(Icons.search,
                //               size: resp.sp(20)),
                //           border: InputBorder.none,
                //           contentPadding: EdgeInsets.symmetric(
                //               vertical: resp.h(10),
                //               horizontal: resp.w(10)),
                //         ),
                //         style: TextStyle(fontSize: resp.sp(12)),
                //       ),
                //     ),
                //   ),
                // ),
                Expanded(
                  child: filtered.isEmpty
                      ? Center(
                          child: Text(
                            LocaleHelper.tr("no_surgeries_found"),
                            style: TextStyle(
                              color: Colors.grey,
                              fontSize: resp.sp(14),
                            ),
                          ),
                        )
                      : ListView.builder(
                          controller: _scrollController,
                          padding:
                              EdgeInsets.only(bottom: resp.h(16)),
                          itemCount: filtered.length,
                          itemBuilder: (context, index) {
                            final surgery = filtered[index];
                            return SurgeryCardWidget(
                              key: ValueKey(surgery.surgeryId),
                              surgery: surgery,
                              resp: resp,
                              onUpdated: () => context
                                  .read<SurgeriesCubit>()
                                  .loadForDoctor(),
                            );
                          },
                        ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  @override
  bool get wantKeepAlive => true;
}

class _AddSurgeryButton extends StatelessWidget {
  final VoidCallback onTap;
  final Responsive resp;

  const _AddSurgeryButton(
      {required this.onTap, required this.resp});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: resp.h(60),
        width: resp.w(60),
        decoration: BoxDecoration(
          color: AppTheme.primaryColor ,
          borderRadius: BorderRadius.circular(resp.w(30)),
          boxShadow: [
            BoxShadow(
              color: Colors.blue.withOpacity(0.4),
              blurRadius: resp.w(8),
              offset: Offset(0, resp.h(3)),
            ),
          ],
        ),
        child: Icon(Icons.add, color: Colors.white, size: resp.sp(28)),
      ),
    );
  }
}


