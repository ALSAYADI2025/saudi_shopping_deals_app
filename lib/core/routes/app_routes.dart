import 'package:flutter/material.dart';
import 'package:saudi_shopping_deals_app/features/auth/forgot_password/forgot_password_screen.dart';
import 'package:saudi_shopping_deals_app/features/auth/login/login_screen.dart';
import 'package:saudi_shopping_deals_app/features/auth/otp/otp_screen.dart';
import 'package:saudi_shopping_deals_app/features/auth/register/register_screen.dart';
import 'package:saudi_shopping_deals_app/features/auth/reset_password/reset_password_screen.dart';
import 'package:saudi_shopping_deals_app/features/cart/cart_screen.dart';
import 'package:saudi_shopping_deals_app/features/checkout/address_screen.dart';
import 'package:saudi_shopping_deals_app/features/checkout/checkout_screen.dart';
import 'package:saudi_shopping_deals_app/features/checkout/payment_screen.dart';
import 'package:saudi_shopping_deals_app/features/contact/contact_us_screen.dart';
import 'package:saudi_shopping_deals_app/features/home/home_screen.dart';
import 'package:saudi_shopping_deals_app/features/onboarding/onboarding_screen.dart';
import 'package:saudi_shopping_deals_app/features/order/order_confirmation_screen.dart';
import 'package:saudi_shopping_deals_app/features/orders/orders_screen.dart';
import 'package:saudi_shopping_deals_app/features/products/product_details_screen.dart';
import 'package:saudi_shopping_deals_app/features/products/products_screen.dart';
import 'package:saudi_shopping_deals_app/features/payment/add_new_card_screen.dart';
import 'package:saudi_shopping_deals_app/features/payment/my_cards_screen.dart';
import 'package:saudi_shopping_deals_app/features/offers/offers_screen.dart';
import 'package:saudi_shopping_deals_app/features/offers/flash_deals_screen.dart';
import 'package:saudi_shopping_deals_app/features/profile/account_information_screen.dart';
import 'package:saudi_shopping_deals_app/features/profile/password_screen.dart';
import 'package:saudi_shopping_deals_app/features/profile/profile_screen.dart';
import 'package:saudi_shopping_deals_app/features/profile/settings_screen.dart';
import 'package:saudi_shopping_deals_app/features/sportswear/sportswear_details_screen.dart';
import 'package:saudi_shopping_deals_app/features/sportswear/sportswear_list_screen.dart';
import 'package:saudi_shopping_deals_app/features/splash/splash_screen.dart';
import 'package:saudi_shopping_deals_app/features/welcome/welcome_screen.dart';
import 'package:saudi_shopping_deals_app/features/wishlist/wishlist_screen.dart';

class AppRoutes {
  static Route onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case '/splash':
        return MaterialPageRoute(builder: (_) => const SplashScreen());

      case '/onboarding':
        return MaterialPageRoute(builder: (_) => const OnboardingScreen());

      case '/login':
        return MaterialPageRoute(builder: (_) => const LoginScreen());

      case '/register':
        return MaterialPageRoute(builder: (_) => const RegisterScreen());

      case '/forgot-password':
        return MaterialPageRoute(builder: (_) => const ForgotPasswordScreen());

      case '/reset-password':
        return MaterialPageRoute(builder: (_) => const ResetPasswordScreen());

      case '/otp':
        return MaterialPageRoute(builder: (_) => const OTPScreen());

      case '/home':
        return MaterialPageRoute(builder: (_) => const HomeScreen());

      case '/product':
        final product =
            settings.arguments as Map<String, dynamic>? ??
            {
              'name': 'منتج',
              'price': '0 ر.س',
              'offer': '',
              'image': 'assets/images/iphone.jpg',
            };
        return MaterialPageRoute(
          builder: (_) => ProductDetailsScreen(product: product),
        );

      case '/cart':
        return MaterialPageRoute(builder: (_) => const CartScreen());

      case '/checkout':
        return MaterialPageRoute(builder: (_) => const CheckoutScreen());

      case '/orders':
        return MaterialPageRoute(builder: (_) => const OrdersScreen());

      case '/profile':
        return MaterialPageRoute(builder: (_) => const ProfileScreen());

      case '/wishlist':
        return MaterialPageRoute(builder: (_) => const WishlistScreen());

      case '/products':
        return MaterialPageRoute(builder: (_) => const ProductsScreen());

      case '/offers':
        return MaterialPageRoute(builder: (_) => const OffersScreen());

      case '/flash-deals':
        return MaterialPageRoute(builder: (_) => const FlashDealsScreen());

      case '/account-info':
        return MaterialPageRoute(
          builder: (_) => const AccountInformationScreen(),
        );

      case '/password':
        return MaterialPageRoute(builder: (_) => const PasswordScreen());

      case '/my-cards':
        return MaterialPageRoute(builder: (_) => const MyCardsScreen());

      case '/settings':
        return MaterialPageRoute(builder: (_) => const SettingsScreen());

      case '/welcome':
        return MaterialPageRoute(builder: (_) => const WelcomeScreen());

      case '/sportswear-list':
        return MaterialPageRoute(builder: (_) => const SportswearListScreen());

      case '/sportswear-details':
        return MaterialPageRoute(
          builder: (_) => const SportswearDetailsScreen(),
        );

      case '/list':
        return MaterialPageRoute(builder: (_) => const SportswearListScreen());

      case '/details':
        final product =
            settings.arguments as Map<String, dynamic>? ??
            {
              'name': 'منتج',
              'price': '0 ر.س',
              'offer': '',
              'image': 'assets/images/iphone.jpg',
            };
        return MaterialPageRoute(
          builder: (_) => ProductDetailsScreen(product: product),
        );

      case '/confirm-success':
        return MaterialPageRoute(
          builder: (_) => const OrderConfirmationScreen(),
        );

      case '/address':
        return MaterialPageRoute(builder: (_) => const AddressScreen());

      case '/payment':
        return MaterialPageRoute(builder: (_) => const PaymentScreen());

      case '/add-card':
        return MaterialPageRoute(builder: (_) => const AddNewCardScreen());

      case '/order-confirmation':
        return MaterialPageRoute(
          builder: (_) => const OrderConfirmationScreen(),
        );

      case '/contact-us':
        return MaterialPageRoute(builder: (_) => const ContactUsScreen());

      default:
        return MaterialPageRoute(builder: (_) => const LoginScreen());
    }
  }
}
