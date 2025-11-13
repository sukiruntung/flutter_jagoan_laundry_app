import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_jagoan_laundry_app/core/constants/colors.dart';
import 'package:flutter_jagoan_laundry_app/presentation/auth/pages/login_page.dart';
import 'package:flutter_jagoan_laundry_app/presentation/auth/pages/onboarding_page.dart';
import 'package:flutter_jagoan_laundry_app/presentation/auth/pages/register_page.dart';
import 'package:flutter_jagoan_laundry_app/presentation/auth/pages/splash_page.dart';
import 'package:flutter_jagoan_laundry_app/presentation/home/pages/main_page.dart';
import 'package:flutter_jagoan_laundry_app/presentation/outlet/pages/no_outlet_page.dart';
import 'package:flutter_jagoan_laundry_app/presentation/outlet/pages/outlet_page.dart';
import 'package:flutter_jagoan_laundry_app/presentation/auth/bloc/login_bloc.dart';
import 'package:flutter_jagoan_laundry_app/presentation/auth/bloc/register_bloc.dart';
import 'package:flutter_jagoan_laundry_app/presentation/outlet/bloc/outlet_bloc.dart';
import 'package:flutter_jagoan_laundry_app/presentation/customer/bloc/customer_bloc.dart';
import 'package:flutter_jagoan_laundry_app/presentation/services/bloc/service_bloc.dart';
import 'package:flutter_jagoan_laundry_app/presentation/perfume/bloc/perfume_bloc.dart';
import 'package:flutter_jagoan_laundry_app/presentation/discount/bloc/discount_bloc.dart';
import 'package:flutter_jagoan_laundry_app/presentation/checkout/bloc/checkout_bloc.dart';
import 'package:flutter_jagoan_laundry_app/presentation/order_detail/bloc/order_detail_bloc.dart';
import 'package:flutter_jagoan_laundry_app/presentation/payment/bloc/payment_bloc.dart';
import 'package:flutter_jagoan_laundry_app/presentation/order/bloc/order_list_bloc.dart';
import 'package:flutter_jagoan_laundry_app/presentation/home/bloc/search_bloc.dart';
import 'package:flutter_jagoan_laundry_app/presentation/expense/bloc/expense_bloc.dart';
import 'package:flutter_jagoan_laundry_app/presentation/report/bloc/report_bloc.dart';
import 'package:flutter_jagoan_laundry_app/presentation/report/bloc/transaction_report_bloc.dart';
import 'package:flutter_jagoan_laundry_app/presentation/report/bloc/consumer_report_bloc.dart';
import 'package:flutter_jagoan_laundry_app/presentation/finance/bloc/finance_bloc.dart';
import 'package:flutter_jagoan_laundry_app/presentation/finance/bloc/omset_bloc.dart';
import 'package:flutter_jagoan_laundry_app/presentation/finance/bloc/profit_loss_bloc.dart';
import 'package:flutter_jagoan_laundry_app/presentation/staff/bloc/staff_bloc.dart';
import 'package:flutter_jagoan_laundry_app/presentation/payment_method/bloc/payment_method_bloc.dart';
import 'package:flutter_jagoan_laundry_app/data/service/auth_service.dart';
import 'package:flutter_jagoan_laundry_app/data/service/report_service.dart';
import 'package:flutter_jagoan_laundry_app/data/service/staff_service.dart';
import 'package:flutter_jagoan_laundry_app/presentation/setting/print/print_service.dart';
import 'package:google_fonts/google_fonts.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await PrintService.instance.init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<LoginBloc>(create: (context) => LoginBloc()),
        BlocProvider<RegisterBloc>(create: (context) => RegisterBloc()),
        BlocProvider<OutletBloc>(create: (context) => OutletBloc()),
        BlocProvider<CustomerBloc>(create: (context) => CustomerBloc()),
        BlocProvider<ServiceBloc>(create: (context) => ServiceBloc()),
        BlocProvider<PerfumeBloc>(create: (context) => PerfumeBloc()),
        BlocProvider<DiscountBloc>(create: (context) => DiscountBloc()),
        BlocProvider<CheckoutBloc>(create: (context) => CheckoutBloc()),
        BlocProvider<OrderDetailBloc>(create: (context) => OrderDetailBloc()),
        BlocProvider<PaymentBloc>(create: (context) => PaymentBloc()),
        BlocProvider<OrderListBloc>(create: (context) => OrderListBloc()),
        BlocProvider<SearchBloc>(create: (context) => SearchBloc()),
        BlocProvider<ExpenseBloc>(create: (context) => ExpenseBloc()),
        BlocProvider<ReportBloc>(create: (context) => ReportBloc()),
        BlocProvider<TransactionReportBloc>(
          create: (context) => TransactionReportBloc(),
        ),
        BlocProvider<FinanceBloc>(create: (context) => FinanceBloc()),
        BlocProvider<OmsetBloc>(create: (context) => OmsetBloc()),
        BlocProvider<ProfitLossBloc>(
          create: (context) => ProfitLossBloc(
            authService: AuthService(),
            reportService: ReportService(),
          ),
        ),
        // Add customer report bloc
        BlocProvider<ConsumerReportBloc>(
          create: (context) => ConsumerReportBloc(),
        ),
        // Add staff bloc
        BlocProvider<StaffBloc>(
          create: (context) => StaffBloc(StaffService()),
        ),
        // Add payment method bloc
        BlocProvider<PaymentMethodBloc>(
          create: (context) => PaymentMethodBloc(),
        ),
      ],
      child: MaterialApp(
        title: 'Jagoan Laundry App',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: AppColors.primary),
          useMaterial3: true,
          textTheme: GoogleFonts.interTextTheme(Theme.of(context).textTheme),
          appBarTheme: AppBarTheme(
            backgroundColor: AppColors.white,
            elevation: 0,
            titleTextStyle: GoogleFonts.inter(
              color: AppColors.primary,
              fontSize: 16.0,
              fontWeight: FontWeight.w500,
            ),
            iconTheme: const IconThemeData(color: AppColors.primary),
          ),
        ),
        home: const SplashPage(),
        routes: {
          '/login': (context) => const LoginPage(),
          '/register': (context) => const RegisterPage(),
          '/home': (context) => const MainPage(),
          '/onboarding': (context) => const OnboardingPage(),
          '/no-outlet': (context) => const NoOutletPage(),
          '/outlet': (context) => const OutletPage(),
        },
      ),
    );
  }
}
