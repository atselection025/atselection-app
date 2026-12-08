import 'dart:ui';
import 'dart:convert';
import 'package:flutter/foundation.dart' show defaultTargetPlatform, kIsWeb, TargetPlatform;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:http/http.dart' as http;
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'firebase_options.dart';
import 'otp_gate.dart';
import 'whatsapp_opener.dart';

class AppTranslations {
  static const Map<String, Map<String, String>> data = {
    'en': {
      'app_title': 'AT SELECTION',
      'tagline': 'Dewan Devdi, Hyd • Pan-India Transport',
      'catalog': 'Catalog',
      'cart_review': 'Cart / Review',
      'order_history': 'Order History',
      'all_sets': 'All Sets',
      'crop_top': 'Crop Top & Choli',
      'plazzo': 'Plazo & Sharara',
      'frocks': 'Frock & Dresses',
      'western_wear': 'Western Wear',
      'pattu_ethnic': 'Pattu & Ethnic',
      'two_pc_set': '2Pc Set',
      'half_sharees': 'Half Sharees',
      'all_sizes': 'All Sizes',
      'rate_on_poster': 'Rate on Poster',
      'search_hint': 'Search code (BG3120615, CTC-01), size (24x34), fabric...',
      'bestseller': 'Bestseller',
      'new_arrival': 'New Arrival',
      'trending': 'Trending',
      'wholesale_set': 'Wholesale Set',
      'price_per_pc': 'Price / pc',
      'pack_price': 'Pack Price',
      'add_set_to_cart': 'Add Set to Cart',
      'add_pack': 'Add Pack',
      'pack_label': 'Set:',
      'order_whatsapp': 'Order on WhatsApp',
      'empty_cart': 'Your wholesale cart is empty',
      'empty_cart_sub': 'Browse designs in the catalog and add packs',
      'est_total': 'Estimated Total',
      'total_sets': 'Total Sets',
      'total_pcs': 'Total Pieces',
      'lang_btn': 'English',
      'choose_lang': 'Select Language / భాషను ఎంచుకోండి',
      'retail_min': 'Wholesale B2B Only',
      'designs_word': 'Designs',
      'no_designs_in': 'No designs found in',
      'no_garments_for': 'No garments found for',
      'no_garments_match': 'No garments match',
      'reset': 'Reset',
      'reset_filters': 'Reset Filters',
      'live_sync': 'LIVE SYNC',
      'b2b_only': 'B2B ONLY',
      'set_word': 'Set',
      'sets_word': 'Sets',
      'rate_as_per_poster': 'As per Poster',
      'rate_as_per_poster_full': 'As per Poster Rate',
      'order_review_title': 'Wholesale Order Review',
      'clear_cart_tooltip': 'Clear Cart',
      'clear_cart_title': 'Clear Wholesale Order?',
      'clear_cart_msg': 'Remove all packs from your active order?',
      'cancel': 'Cancel',
      'clear_all': 'Clear All',
      'retailer_dispatch_title': 'Retailer & Transport Dispatch Details',
      'shop_firm_name': 'Shop / Firm Name',
      'city_station': 'City / Station',
      'contact_person': 'Contact Person',
      'phone_number': 'Phone Number',
      'preferred_transport': 'Preferred Transport / Courier (Optional)',
      'transport_hint': 'e.g. BMTC, VRL, RTC Cargo, Patel Transport',
      'order_items': 'Order Items',
      'pack_unit_plural': 'Pack(s)',
      'pk_short': 'pk',
      'pcs_short': 'pcs',
      'bill_summary': 'Wholesale Bill Summary',
      'total_packs_label': 'Total Packs',
      'packs_word': 'Packs',
      'total_garment_pcs': 'Total Garment Pieces',
      'pieces_word': 'Pieces',
      'transport_parcel_est': 'Transport Parcel Estimate',
      'zero_boxes': '0 Boxes',
      'box_word': 'Box',
      'est_order_total': 'Estimated Order Total',
      'confirm_send_whatsapp': 'Confirm & Send via WhatsApp',
      'whatsapp_order_title': 'WhatsApp Wholesale Order',
      'order_archived_hint': 'Archived to Order History! Opening AT Selection WhatsApp (+91 9701515477) with item photo links & combined gallery link.',
      'close': 'Close',
      'clear_cart_done': 'Clear Cart & New Order',
      'cart_cleared_next': 'Cart cleared for your next wholesale order!',
      'past_orders_title': 'Past Wholesale Orders',
      'no_past_orders': 'No past orders yet',
      'past_orders_hint': 'Orders confirmed on WhatsApp will be archived here',
      'items_in_order': 'Items in this order:',
      'total_prefix': 'Total:',
      'reorder_packs': 'Re-Order Packs',
      'delete_record': 'Delete Record',
      'added_to_cart_toast': 'added to your cart!',
      'wholesale_piece_rate': 'Wholesale Piece Rate',
      'one_full_set_pack': '1 Full Set (Pack)',
      'pcs_set_suffix': 'Pcs Set',
      'wholesale_specs': 'Wholesale Specifications',
      'fabric': 'Fabric',
      'size_set_in_pack': 'Size Set in Pack',
      'color_assortment': 'Color Assortment in Pack',
      'add_one_pack_cart': 'Add 1 Pack to Cart',
      'done': 'Done',
      'verified_b2b': 'Verified',
      'wholesale_only_badge': 'WHOLESALE ONLY',
      'wholesale_ticker': '📦 Min 1 Set • 🚚 Pan-India Transport Dispatch',
      'search_bar_hint': 'Search Design No, Category (Frock, Crop Top, Plazo)...',
      'designs_found_label': 'Designs found',
      'all_cats_btn': 'All 8',
      'all_categories_title': 'Select Category',
      'order_btn': 'Order',
      'add_btn': 'Add',
      'quick_order_title': 'Quick WhatsApp Order',
      'quick_order_sub': 'Added to cart and opening AT Selection WhatsApp (+91 9701515477):',
      'send_whatsapp_now': 'Send on WhatsApp',
      'whatsapp_opening_toast': 'Opening WhatsApp (+91 9701515477) with photo & gallery links...',
      'all_short': 'ALL',
      'frocks_short': 'FROCKS',
      'crop_top_short': 'CROP TOP',
      'western_short': 'WESTERN',
      'plazzo_short': 'PLAZO',
      'pattu_short': 'PATTU',
      'two_pc_short': '2PC SET',
      'half_sharees_short': 'HALF SAREE',
      'copy_and_clear': 'Copy & Clear Cart',
      'copied_and_cleared': 'Order copied & cart cleared for next order!',
      'shared_gallery_title': 'Order Photos Together',
      'load_all_cart': 'Load All into Cart',
      'loaded_into_cart': 'Shared order items loaded into cart!',
      'track_tab': 'Track',
      'track_title': 'Transport & Bilty (LR) Tracker',
      'track_sub': 'Enter your Order ID or Lorry Receipt (Bilty / LR No.) to request a Bilty copy or check transport parcel details:',
      'lr_number_label': 'Order ID / Bilty (LR) No.',
      'shop_station_label': 'Shop Name / City (Station)',
      'select_carrier': 'Select Transport / Parcel Service:',
      'request_bilty_wa': 'Request Bilty on WhatsApp',
      'bilty_dialog_title': 'Transport Bilty / LR Inquiry',
      'bilty_copied_toast': 'Bilty tracking inquiry copied! Paste into WhatsApp.',
      'saved_dispatches': 'Your Order Bilty & Dispatch Records',
      'no_dispatches_yet': 'No orders to track yet. Confirmed orders appear here to save Bilty / LR numbers.',
      'add_update_bilty': 'Update Bilty / LR',
      'bilty_no_field': 'Bilty / LR Number',
      'transport_name_field': 'Transport / Lorry Name',
      'dispatch_status_field': 'Dispatch Status',
      'save_bilty': 'Save Bilty Details',
      'bilty_saved_toast': 'Bilty / LR details saved!',
      'carrier_portals_title': 'Official Transport Tracking Links (Use LR / Bilty No.)',
      'link_copied_toast': 'Tracking link copied!',
      'showroom_info_title': 'ATS - AT SELECTION Showroom',
      'showroom_address_label': 'Showroom Address:',
      'showroom_phone_label': 'WhatsApp Desk / Phone:',
      'showroom_website_label': 'Official Website & Catalog:',
      'showroom_policy_label': 'Wholesale B2B Policy:',
      'showroom_policy_body': '• Direct Factory Rates for Retailers & Boutiques.\n'
          '• Sold strictly in full sets/packs (3, 4, 5, 6 or 12 pcs).\n'
          '• Daily transport parcel dispatch across Telangana, Andhra Pradesh, Karnataka & Maharashtra.\n'
          '• Transport: BMTC, VRL, RTC Cargo & Private Transports.',
    },
    'te': {
      'app_title': 'ఎటి సెలెక్షన్',
      'tagline': 'దివాన్ దేవ్డీ, హైదరాబాద్ • పాన్-ఇండియా రవాణా',
      'catalog': 'కేటలాగ్',
      'cart_review': 'కార్ట్ / ఆర్డర్',
      'order_history': 'ఆర్డర్ల రికార్డు',
      'all_sets': 'అన్ని రకాలు',
      'crop_top': 'క్రాప్ టాప్ & చోలీ',
      'plazzo': 'ప్లాజో & షరారా',
      'frocks': 'ఫ్రాక్స్ & డ్రెస్సులు',
      'western_wear': 'వెస్టర్న్ వేర్',
      'pattu_ethnic': 'పట్టు & ఎత్నిక్',
      'two_pc_set': '2 పీస్ సెట్',
      'half_sharees': 'హాఫ్ శారీస్',
      'all_sizes': 'అన్ని సైజులు',
      'rate_on_poster': 'పోస్టర్‌పై ధర',
      'search_hint': 'కోడ్ (BG3120615), సైజ్ (24x34), కలర్ వెతకండి...',
      'bestseller': 'బెస్ట్ సెల్లర్',
      'new_arrival': 'కొత్త కలెక్షన్',
      'trending': 'ట్రెండింగ్',
      'wholesale_set': 'హోల్‌సేల్ సెట్',
      'price_per_pc': 'పీస్ ధర',
      'pack_price': 'సెట్ మొత్తం ధర',
      'add_set_to_cart': 'కార్ట్‌కు జోడించండి',
      'add_pack': 'ప్యాక్ జోడించండి',
      'pack_label': 'సెట్:',
      'order_whatsapp': 'వాట్సాప్‌లో ఆర్డర్ చేయండి',
      'empty_cart': 'మీ హోల్‌సేల్ కార్ట్ ఖాళీగా ఉంది',
      'empty_cart_sub': 'కేటలాగ్‌లో డిజైన్లు చూసి సెట్లు జోడించండి',
      'est_total': 'మొత్తం అంచనా బిల్లు',
      'total_sets': 'మొత్తం సెట్లు',
      'total_pcs': 'మొత్తం పీసులు',
      'lang_btn': 'తెలుగు',
      'choose_lang': 'భాషను ఎంచుకోండి / Select Language',
      'retail_min': 'హోల్‌సేల్ B2B మాత్రమే',
      'designs_word': 'డిజైన్లు',
      'no_designs_in': 'డిజైన్లు లేవు:',
      'no_garments_for': 'దీని కోసం డిజైన్లు లేవు:',
      'no_garments_match': 'సరిపోలే డిజైన్లు లేవు:',
      'reset': 'రీసెట్',
      'reset_filters': 'ఫిల్టర్లు రీసెట్ చేయండి',
      'live_sync': 'లైవ్ సింక్',
      'b2b_only': 'B2B మాత్రమే',
      'set_word': 'సెట్',
      'sets_word': 'సెట్లు',
      'rate_as_per_poster': 'పోస్టర్‌పై ధర',
      'rate_as_per_poster_full': 'పోస్టర్ రేటు ప్రకారం',
      'order_review_title': 'హోల్‌సేల్ ఆర్డర్ సమీక్ష',
      'clear_cart_tooltip': 'కార్ట్ ఖాళీ చేయండి',
      'clear_cart_title': 'హోల్‌సేల్ ఆర్డర్ తొలగించాలా?',
      'clear_cart_msg': 'మీ ప్రస్తుత ఆర్డర్ నుండి అన్ని ప్యాక్‌లను తొలగించాలా?',
      'cancel': 'రద్దు',
      'clear_all': 'అన్నీ తొలగించండి',
      'retailer_dispatch_title': 'రిటైలర్ & ట్రాన్స్‌పోర్ట్ వివరాలు',
      'shop_firm_name': 'షాప్ / సంస్థ పేరు',
      'city_station': 'నగరం / స్టేషన్',
      'contact_person': 'సంప్రదించాల్సిన వ్యక్తి',
      'phone_number': 'ఫోన్ నంబర్',
      'preferred_transport': 'కోరుకున్న ట్రాన్స్‌పోర్ట్ / కొరియర్ (ఐచ్ఛికం)',
      'transport_hint': 'ఉదా. BMTC, VRL, RTC కార్గో, పటేల్ ట్రాన్స్‌పోర్ట్',
      'order_items': 'ఆర్డర్ వస్తువులు',
      'pack_unit_plural': 'ప్యాక్(లు)',
      'pk_short': 'ప్యాక్',
      'pcs_short': 'పీసులు',
      'bill_summary': 'హోల్‌సేల్ బిల్ వివరాలు',
      'total_packs_label': 'మొత్తం ప్యాక్‌లు',
      'packs_word': 'ప్యాక్‌లు',
      'total_garment_pcs': 'మొత్తం గార్మెంట్ పీసులు',
      'pieces_word': 'పీసులు',
      'transport_parcel_est': 'ట్రాన్స్‌పోర్ట్ పార్శిల్ అంచనా',
      'zero_boxes': '0 బాక్స్‌లు',
      'box_word': 'బాక్స్',
      'est_order_total': 'అంచనా మొత్తం బిల్లు',
      'confirm_send_whatsapp': 'ధృవీకరించి వాట్సాప్ ద్వారా పంపండి',
      'whatsapp_order_title': 'వాట్సాప్ హోల్‌సేల్ ఆర్డర్',
      'order_archived_hint': 'ఆర్డర్ల రికార్డులో సేవ్ అయింది! ఫోటో లింక్‌లతో AT Selection వాట్సాప్ (+91 9701515477) తెరుస్తోంది.',
      'close': 'మూసివేయండి',
      'clear_cart_done': 'కార్ట్ క్లియర్ చేసి కొత్త ఆర్డర్',
      'cart_cleared_next': 'తదుపరి ఆర్డర్ కోసం కార్ట్ క్లియర్ అయింది!',
      'past_orders_title': 'గత హోల్‌సేల్ ఆర్డర్లు',
      'no_past_orders': 'ఇంకా గత ఆర్డర్లు లేవు',
      'past_orders_hint': 'వాట్సాప్‌లో ధృవీకరించిన ఆర్డర్లు ఇక్కడ సేవ్ అవుతాయి',
      'items_in_order': 'ఈ ఆర్డర్‌లోని వస్తువులు:',
      'total_prefix': 'మొత్తం:',
      'reorder_packs': 'మళ్ళీ ఆర్డర్ చేయండి',
      'delete_record': 'రికార్డు తొలగించండి',
      'added_to_cart_toast': 'మీ కార్ట్‌కు జోడించబడింది!',
      'wholesale_piece_rate': 'హోల్‌సేల్ పీస్ ధర',
      'one_full_set_pack': '1 పూర్తి సెట్ (ప్యాక్)',
      'pcs_set_suffix': 'పీసుల సెట్',
      'wholesale_specs': 'హోల్‌సేల్ వివరాలు',
      'fabric': 'ఫ్యాబ్రిక్ / వస్త్రం',
      'size_set_in_pack': 'ప్యాక్‌లో సైజులు',
      'color_assortment': 'ప్యాక్‌లో రంగులు',
      'add_one_pack_cart': 'కార్ట్‌లో 1 ప్యాక్ జోడించండి',
      'done': 'పూర్తయింది',
      'verified_b2b': 'ధృవీకృత',
      'wholesale_only_badge': 'హోల్‌సేల్ మాత్రమే',
      'wholesale_ticker': '📦 కనీసం 1 సెట్ • 🚚 పాన్-ఇండియా ట్రాన్స్‌పోర్ట్',
      'search_bar_hint': 'డిజైన్ నం, రకం (ఫ్రాక్, క్రాప్ టాప్, ప్లాజో) వెతకండి...',
      'designs_found_label': 'డిజైన్లు ఉన్నాయి',
      'all_cats_btn': 'అన్ని 8',
      'all_categories_title': 'వర్గాన్ని ఎంచుకోండి',
      'order_btn': 'ఆర్డర్',
      'add_btn': 'జోడించు',
      'quick_order_title': 'త్వరిత వాట్సాప్ ఆర్డర్',
      'quick_order_sub': 'కార్ట్‌లో చేర్చబడింది! AT Selection వాట్సాప్ (+91 9701515477) తెరుస్తోంది:',
      'send_whatsapp_now': 'వాట్సాప్‌లో పంపండి',
      'whatsapp_opening_toast': 'ఫోటో లింక్‌లతో వాట్సాప్ (+91 9701515477) తెరుస్తోంది...',
      'all_short': 'అన్నీ',
      'frocks_short': 'ఫ్రాక్స్',
      'crop_top_short': 'క్రాప్ టాప్',
      'western_short': 'వెస్టర్న్',
      'plazzo_short': 'ప్లాజో',
      'pattu_short': 'పట్టు',
      'two_pc_short': '2 పీస్',
      'half_sharees_short': 'హాఫ్ శారీ',
      'copy_and_clear': 'కాపీ చేసి కార్ట్ క్లియర్ చేయండి',
      'copied_and_cleared': 'ఆర్డర్ కాపీ అయింది & కార్ట్ రీసెట్ అయింది!',
      'shared_gallery_title': 'ఆర్డర్ ఫోటోలు అన్నీ ఒకేచోట',
      'load_all_cart': 'అన్నీ కార్ట్‌లోకి లోడ్ చేయండి',
      'loaded_into_cart': 'షేర్ చేసిన ఆర్డర్ కార్ట్‌లోకి చేర్చబడింది!',
      'track_tab': 'ట్రాక్',
      'track_title': 'ట్రాన్స్‌పోర్ట్ & బిల్టీ (LR) ట్రాకింగ్',
      'track_sub': 'మీ ఆర్డర్ నంబర్ లేదా బిల్టీ (LR నం) నమోదు చేసి ట్రాన్స్‌పోర్ట్ పార్శిల్ వివరాలు అడగండి:',
      'lr_number_label': 'ఆర్డర్ నం / బిల్టీ (LR) నంబర్',
      'shop_station_label': 'షాప్ పేరు / ఊరు (స్టేషన్)',
      'select_carrier': 'ట్రాన్స్‌పోర్ట్ / కొరియర్ ఎంచుకోండి:',
      'request_bilty_wa': 'వాట్సాప్‌లో బిల్టీ అడగండి',
      'bilty_dialog_title': 'ట్రాన్స్‌పోర్ట్ బిల్టీ / LR విచారణ',
      'bilty_copied_toast': 'బిల్టీ మెసేజ్ కాపీ అయింది! వాట్సాప్‌లో పంపండి.',
      'saved_dispatches': 'మీ ఆర్డర్ల బిల్టీ & డిస్పాచ్ వివరాలు',
      'no_dispatches_yet': 'ఇంకా ఆర్డర్లు లేవు. ధృవీకరించిన ఆర్డర్ల బిల్టీ (LR) వివరాలు ఇక్కడ సేవ్ అవుతాయి.',
      'add_update_bilty': 'బిల్టీ / LR నం జోడించండి',
      'bilty_no_field': 'బిల్టీ / LR నంబర్',
      'transport_name_field': 'ట్రాన్స్‌పోర్ట్ / లారీ పేరు',
      'dispatch_status_field': 'డిస్పాచ్ స్టేటస్',
      'save_bilty': 'బిల్టీ వివరాలు సేవ్ చేయండి',
      'bilty_saved_toast': 'బిల్టీ / LR వివరాలు సేవ్ అయ్యాయి!',
      'carrier_portals_title': 'ట్రాన్స్‌పోర్ట్ వెబ్‌సైట్ లింకులు (LR నంబర్‌తో చూడండి)',
      'link_copied_toast': 'ట్రాకింగ్ లింక్ కాపీ అయింది!',
      'showroom_info_title': 'ATS - AT SELECTION షోరూమ్',
      'showroom_address_label': 'షోరూమ్ చిరునామా:',
      'showroom_phone_label': 'వాట్సాప్ / ఫోన్ నంబర్:',
      'showroom_website_label': 'అధికారిక వెబ్‌సైట్ & కేటలాగ్:',
      'showroom_policy_label': 'హోల్‌సేల్ B2B విధానం:',
      'showroom_policy_body': '• రిటైలర్లు & బోటిక్‌లకు డైరెక్ట్ ఫ్యాక్టరీ ధరలు.\n'
          '• పూర్తి సెట్ల వారీగా మాత్రమే విక్రయం (3, 4, 5, 6 లేదా 12 పీసులు).\n'
          '• తెలంగాణ, ఆంధ్రప్రదేశ్, కర్ణాటక & మహారాష్ట్ర అంతటా ప్రతిరోజూ పార్శిల్ డిస్పాచ్.\n'
          '• ట్రాన్స్‌పోర్ట్: BMTC, VRL, RTC కార్గో & ప్రైవేట్ ట్రాన్స్‌పోర్ట్స్.',
    }
  };

  static String tr(String locale, String key) {
    return data[locale]?[key] ?? data['en']?[key] ?? key;
  }
}


void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  if (kIsWeb || defaultTargetPlatform == TargetPlatform.android) {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
  }
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => WholesaleCartProvider()
            ..loadCatalog()
            ..loadSavedLanguage()
            ..loadSavedCart()
            ..loadSavedOrders(),
        ),
        ChangeNotifierProvider(
          create: (_) => OtpAccessProvider()..initialize(),
        ),
      ],
      child: const ATSelectionApp(),
    ),
  );
}

/// Models a garment item for AT Selection wholesale catalog
class GarmentItem {
  static const String websiteBaseUrl = 'https://www.atselection.in/';

  static const Map<String, String> _categoryAliases = {
    'Crop Top': 'Crop Top & Choli',
    'Plazzo': 'Plazo & Sharara',
    'Frocks': 'Frock & Dresses',
    'Gowns': 'Frock & Dresses',
    'Saree Gowns': 'Half Sharees',
  };

  static String normalizeCategory(String raw) {
    final trimmed = raw.trim();
    return _categoryAliases[trimmed] ?? trimmed;
  }

  final String id;
  final String? cartKey;
  final String title;
  final String category;
  final int packSize; // e.g. 3, 4, 5, 6 or 12 pieces per set
  final double wholesalePrice; // Price per piece (0 if printed only on poster)
  final String imageAsset; // Local asset image or https://atselection.in URL
  final String fabric;
  final String sizeRange;
  final List<String> colors;
  final String badge; // 'Bestseller', 'New Arrival', 'ATS Special', 'Trending'
  final String? videoUrl; // Optional reference URL

  const GarmentItem({
    required this.id,
    this.cartKey,
    required this.title,
    required this.category,
    required this.packSize,
    required this.wholesalePrice,
    required this.imageAsset,
    required this.fabric,
    required this.sizeRange,
    required this.colors,
    this.badge = 'Wholesale Set',
    this.videoUrl,
  });

  String get normalizedCategory => normalizeCategory(category);
  String get uniqueKey => cartKey ?? '$normalizedCategory::$id';

  String get sizeTag {
    final match = RegExp(r'(\d{2}\s*[xX]\s*\d{2})').firstMatch(sizeRange);
    if (match != null) {
      return match.group(1)!.replaceAll(RegExp(r'\s+'), '').toLowerCase();
    }
    if (sizeRange.toLowerCase().contains('free')) return 'Free Size';
    return '';
  }

  double get packPrice => wholesalePrice * packSize;

  factory GarmentItem.fromWebsiteJson(Map<String, dynamic> json) {
    final rawDesignNo = json['design_no']?.toString().trim() ?? '';
    final id = rawDesignNo.isNotEmpty ? rawDesignNo : 'ATS-${json['id'] ?? ''}';
    final normalizedCat = normalizeCategory(json['category']?.toString() ?? 'Frock & Dresses');
    final sizeRatio = json['size_ratio']?.toString() ?? 'Standard Set';
    final packMatch = RegExp(r'(\d+)\s*Pcs', caseSensitive: false).firstMatch(sizeRatio);
    final packSize = packMatch != null ? (int.tryParse(packMatch.group(1)!) ?? 6) : 6;

    final rawRate = json['wholesale_rate']?.toString() ?? '';
    final parsedRate = double.tryParse(rawRate.replaceAll(RegExp(r'[^0-9.]'), '')) ?? 0.0;

    final rawImg = (json['image']?.toString() ?? '').trim();
    final imageUrl = rawImg.startsWith('http://') || rawImg.startsWith('https://')
        ? rawImg
        : '$websiteBaseUrl${rawImg.replaceFirst(RegExp(r'^/+'), '')}';

    final rawColors = json['colors'];
    final colors = rawColors is List && rawColors.isNotEmpty
        ? rawColors.map((c) => c.toString()).toList()
        : <String>['Showroom Assorted Colors'];

    return GarmentItem(
      id: id,
      cartKey: '$normalizedCat::$id',
      title: json['name']?.toString().trim() ?? 'AT Selection $id',
      category: normalizedCat,
      packSize: packSize,
      wholesalePrice: parsedRate,
      imageAsset: imageUrl,
      fabric: json['fabric_type']?.toString().trim().isNotEmpty == true
          ? json['fabric_type'].toString().trim()
          : (json['description']?.toString() ?? 'Dewan Devdi Wholesale Quality'),
      sizeRange: sizeRatio,
      colors: colors,
      badge: parsedRate > 0 ? '₹${parsedRate.toInt()}/pc' : 'Wholesale Set',
    );
  }
}

/// Renders garment image from either local asset path or live website URL
Widget buildAppGarmentImage(
  String imagePath, {
  BoxFit fit = BoxFit.contain,
  Alignment alignment = Alignment.center,
  double? width,
  double? height,
  double placeholderIconSize = 40,
}) {
  if (imagePath.startsWith('http://') || imagePath.startsWith('https://')) {
    return Image.network(
      imagePath,
      fit: fit,
      alignment: alignment,
      width: width,
      height: height,
      gaplessPlayback: true,
      webHtmlElementStrategy: WebHtmlElementStrategy.fallback,
      errorBuilder: (context, error, stackTrace) => Container(
        color: Colors.grey.shade200,
        child: Icon(Icons.image_not_supported, size: placeholderIconSize, color: Colors.grey),
      ),
      loadingBuilder: (context, child, loadingProgress) {
        if (loadingProgress == null) return child;
        return Center(
          child: SizedBox(
            width: 24,
            height: 24,
            child: CircularProgressIndicator(
              value: loadingProgress.expectedTotalBytes != null
                  ? loadingProgress.cumulativeBytesLoaded / loadingProgress.expectedTotalBytes!
                  : null,
              strokeWidth: 2,
              color: const Color(0xFF8B0000),
            ),
          ),
        );
      },
    );
  }
  return Image.asset(
    imagePath,
    fit: fit,
    alignment: alignment,
    width: width,
    height: height,
    errorBuilder: (context, error, stackTrace) => Container(
      color: Colors.grey.shade200,
      child: Icon(Icons.image_not_supported, size: placeholderIconSize, color: Colors.grey),
    ),
  );
}

/// Official AT Selection Catalog with Real Dewan Devdi Showroom Collections
const List<GarmentItem> kSampleGarments = [
  // --- CROP TOP & CHOLI COLLECTION (20 SETS) ---
  GarmentItem(
    id: 'CTC-01',
    title: 'ATS Designer Crop Top & Choli (CTC-01)',
    category: 'Crop Top',
    packSize: 4,
    wholesalePrice: 480.0,
    imageAsset: 'assets/images/crop_top/crop_top_1.jpeg',
    fabric: 'Heavy Designer Crop Top with Pleated Choli Skirt',
    sizeRange: '24 x 32',
    colors: ['Showroom Assorted Colors'],
    badge: 'New Arrival',
  ),
  GarmentItem(
    id: 'CTC-02',
    title: 'ATS Designer Crop Top & Choli (CTC-02)',
    category: 'Crop Top',
    packSize: 4,
    wholesalePrice: 480.0,
    imageAsset: 'assets/images/crop_top/crop_top_2.jpeg',
    fabric: 'Heavy Designer Crop Top with Pleated Choli Skirt',
    sizeRange: '24 x 32',
    colors: ['Showroom Assorted Colors'],
    badge: 'New Arrival',
  ),
  GarmentItem(
    id: 'CTC-03',
    title: 'ATS Designer Crop Top & Choli (CTC-03)',
    category: 'Crop Top',
    packSize: 4,
    wholesalePrice: 480.0,
    imageAsset: 'assets/images/crop_top/crop_top_3.jpeg',
    fabric: 'Heavy Designer Crop Top with Pleated Choli Skirt',
    sizeRange: '24 x 32',
    colors: ['Showroom Assorted Colors'],
    badge: 'New Arrival',
  ),
  GarmentItem(
    id: 'CTC-04',
    title: 'ATS Designer Crop Top & Choli (CTC-04)',
    category: 'Crop Top',
    packSize: 4,
    wholesalePrice: 480.0,
    imageAsset: 'assets/images/crop_top/crop_top_4.jpeg',
    fabric: 'Heavy Designer Crop Top with Pleated Choli Skirt',
    sizeRange: '24 x 32',
    colors: ['Showroom Assorted Colors'],
    badge: 'New Arrival',
  ),
  GarmentItem(
    id: 'CTC-05',
    title: 'ATS Designer Crop Top & Choli (CTC-05)',
    category: 'Crop Top',
    packSize: 4,
    wholesalePrice: 480.0,
    imageAsset: 'assets/images/crop_top/crop_top_5.jpeg',
    fabric: 'Heavy Designer Crop Top with Pleated Choli Skirt',
    sizeRange: '24 x 32',
    colors: ['Showroom Assorted Colors'],
    badge: 'New Arrival',
  ),
  GarmentItem(
    id: 'CTC-06',
    title: 'ATS Designer Crop Top & Choli (CTC-06)',
    category: 'Crop Top',
    packSize: 4,
    wholesalePrice: 480.0,
    imageAsset: 'assets/images/crop_top/crop_top_6.jpeg',
    fabric: 'Heavy Designer Crop Top with Pleated Choli Skirt',
    sizeRange: '24 x 32',
    colors: ['Showroom Assorted Colors'],
    badge: 'New Arrival',
  ),
  GarmentItem(
    id: 'CTC-07',
    title: 'ATS Designer Crop Top & Choli (CTC-07)',
    category: 'Crop Top',
    packSize: 4,
    wholesalePrice: 480.0,
    imageAsset: 'assets/images/crop_top/crop_top_7.jpeg',
    fabric: 'Heavy Designer Crop Top with Pleated Choli Skirt',
    sizeRange: '24 x 32',
    colors: ['Showroom Assorted Colors'],
    badge: 'New Arrival',
  ),
  GarmentItem(
    id: 'CTC-08',
    title: 'ATS Designer Crop Top & Choli (CTC-08)',
    category: 'Crop Top',
    packSize: 4,
    wholesalePrice: 480.0,
    imageAsset: 'assets/images/crop_top/crop_top_8.jpeg',
    fabric: 'Heavy Designer Crop Top with Pleated Choli Skirt',
    sizeRange: '24 x 32',
    colors: ['Showroom Assorted Colors'],
    badge: 'New Arrival',
  ),
  GarmentItem(
    id: 'CTC-09',
    title: 'ATS Designer Crop Top & Choli (CTC-09)',
    category: 'Crop Top',
    packSize: 4,
    wholesalePrice: 480.0,
    imageAsset: 'assets/images/crop_top/crop_top_9.jpeg',
    fabric: 'Heavy Designer Crop Top with Pleated Choli Skirt',
    sizeRange: '24 x 32',
    colors: ['Showroom Assorted Colors'],
    badge: 'New Arrival',
  ),
  GarmentItem(
    id: 'CTC-10',
    title: 'ATS Designer Crop Top & Choli (CTC-10)',
    category: 'Crop Top',
    packSize: 4,
    wholesalePrice: 480.0,
    imageAsset: 'assets/images/crop_top/crop_top_10.jpeg',
    fabric: 'Heavy Designer Crop Top with Pleated Choli Skirt',
    sizeRange: '24 x 32',
    colors: ['Showroom Assorted Colors'],
    badge: 'New Arrival',
  ),
  GarmentItem(
    id: 'CTC-11',
    title: 'ATS Designer Crop Top & Choli (CTC-11)',
    category: 'Crop Top',
    packSize: 4,
    wholesalePrice: 480.0,
    imageAsset: 'assets/images/crop_top/crop_top_11.jpeg',
    fabric: 'Heavy Designer Crop Top with Pleated Choli Skirt',
    sizeRange: '24 x 32',
    colors: ['Showroom Assorted Colors'],
    badge: 'New Arrival',
  ),
  GarmentItem(
    id: 'CTC-12',
    title: 'ATS Designer Crop Top & Choli (CTC-12)',
    category: 'Crop Top',
    packSize: 4,
    wholesalePrice: 480.0,
    imageAsset: 'assets/images/crop_top/crop_top_12.jpeg',
    fabric: 'Heavy Designer Crop Top with Pleated Choli Skirt',
    sizeRange: '24 x 32',
    colors: ['Showroom Assorted Colors'],
    badge: 'New Arrival',
  ),
  GarmentItem(
    id: 'CTC-13',
    title: 'ATS Designer Crop Top & Choli (CTC-13)',
    category: 'Crop Top',
    packSize: 4,
    wholesalePrice: 480.0,
    imageAsset: 'assets/images/crop_top/crop_top_13.jpeg',
    fabric: 'Heavy Designer Crop Top with Pleated Choli Skirt',
    sizeRange: '24 x 32',
    colors: ['Showroom Assorted Colors'],
    badge: 'New Arrival',
  ),
  GarmentItem(
    id: 'CTC-14',
    title: 'ATS Designer Crop Top & Choli (CTC-14)',
    category: 'Crop Top',
    packSize: 4,
    wholesalePrice: 480.0,
    imageAsset: 'assets/images/crop_top/crop_top_14.jpeg',
    fabric: 'Heavy Designer Crop Top with Pleated Choli Skirt',
    sizeRange: '24 x 32',
    colors: ['Showroom Assorted Colors'],
    badge: 'New Arrival',
  ),
  GarmentItem(
    id: 'CTC-15',
    title: 'ATS Designer Crop Top & Choli (CTC-15)',
    category: 'Crop Top',
    packSize: 4,
    wholesalePrice: 480.0,
    imageAsset: 'assets/images/crop_top/crop_top_15.jpeg',
    fabric: 'Heavy Designer Crop Top with Pleated Choli Skirt',
    sizeRange: '24 x 32',
    colors: ['Showroom Assorted Colors'],
    badge: 'New Arrival',
  ),
  GarmentItem(
    id: 'CTC-16',
    title: 'ATS Designer Crop Top & Choli (CTC-16)',
    category: 'Crop Top',
    packSize: 4,
    wholesalePrice: 480.0,
    imageAsset: 'assets/images/crop_top/crop_top_16.jpeg',
    fabric: 'Heavy Designer Crop Top with Pleated Choli Skirt',
    sizeRange: '24 x 32',
    colors: ['Showroom Assorted Colors'],
    badge: 'New Arrival',
  ),
  GarmentItem(
    id: 'CTC-17',
    title: 'ATS Designer Crop Top & Choli (CTC-17)',
    category: 'Crop Top',
    packSize: 4,
    wholesalePrice: 480.0,
    imageAsset: 'assets/images/crop_top/crop_top_17.jpeg',
    fabric: 'Heavy Designer Crop Top with Pleated Choli Skirt',
    sizeRange: '24 x 32',
    colors: ['Showroom Assorted Colors'],
    badge: 'New Arrival',
  ),
  GarmentItem(
    id: 'CTC-18',
    title: 'ATS Designer Crop Top & Choli (CTC-18)',
    category: 'Crop Top',
    packSize: 4,
    wholesalePrice: 480.0,
    imageAsset: 'assets/images/crop_top/crop_top_18.jpeg',
    fabric: 'Heavy Designer Crop Top with Pleated Choli Skirt',
    sizeRange: '24 x 32',
    colors: ['Showroom Assorted Colors'],
    badge: 'New Arrival',
  ),
  GarmentItem(
    id: 'CTC-19',
    title: 'ATS Designer Crop Top & Choli (CTC-19)',
    category: 'Crop Top',
    packSize: 4,
    wholesalePrice: 480.0,
    imageAsset: 'assets/images/crop_top/crop_top_19.jpeg',
    fabric: 'Heavy Designer Crop Top with Pleated Choli Skirt',
    sizeRange: '24 x 32',
    colors: ['Showroom Assorted Colors'],
    badge: 'New Arrival',
  ),
  GarmentItem(
    id: 'CTC-20',
    title: 'ATS Designer Crop Top & Choli (CTC-20)',
    category: 'Crop Top',
    packSize: 4,
    wholesalePrice: 480.0,
    imageAsset: 'assets/images/crop_top/crop_top_20.jpeg',
    fabric: 'Heavy Designer Crop Top with Pleated Choli Skirt',
    sizeRange: '24 x 32',
    colors: ['Showroom Assorted Colors'],
    badge: 'New Arrival',
  ),

  // --- REAL ATS CATALOG POSTERS (DIRECT SHOWROOM SETS) ---
  GarmentItem(
    id: 'BG3068430',
    title: 'ATS Floral Peplum Kurti & Pleated Plazzo Suit',
    category: 'Plazzo',
    packSize: 3,
    wholesalePrice: 452.0,
    imageAsset: 'assets/images/ats/ats_bg3068430.jpg',
    fabric: 'Heavy Pleated Soft Crepe Plazzo with Floral Peplum Top & Net Dupatta',
    sizeRange: '18 x 22 (Ages 3-6 yrs)',
    colors: ['Peach', 'Baby Pink', 'Pista Green'],
    badge: 'Bestseller',
    videoUrl: 'https://www.instagram.com/a_ts_selection/',
  ),
  GarmentItem(
    id: 'AH67086482',
    title: 'ATS Royal Draped Saree Gown (Ombre Flare)',
    category: 'Saree Gowns',
    packSize: 4,
    wholesalePrice: 506.0,
    imageAsset: 'assets/images/ats/ats_ah67086482.jpg',
    fabric: 'Pleated Ombre Flare with Embroidered Bodice & Attached Saree Pallu Drape',
    sizeRange: '22 x 32 (Ages 5-11 yrs)',
    colors: ['Rani Pink', 'Sky Blue', 'Parrot Green', 'Mustard Yellow'],
    badge: 'New Arrival',
    videoUrl: 'https://www.instagram.com/a_ts_selection/',
  ),
  GarmentItem(
    id: 'AH1834566',
    title: 'ATS Teen Royal Stripe Pleated Gown with Latkan',
    category: 'Gowns',
    packSize: 3,
    wholesalePrice: 584.0,
    imageAsset: 'assets/images/ats/ats_ah1834566.jpg',
    fabric: 'Embroidered Zari Bodice with Dual-Tone Stripe Pleated Flare & Latkan',
    sizeRange: '34, 36, 38 (Teens & Young Adults)',
    colors: ['Bottle Green', 'Deep Wine / Maroon', 'Mustard Gold'],
    badge: 'ATS Premium',
    videoUrl: 'https://www.instagram.com/a_ts_selection/',
  ),

  // --- PLAZZO SUITS COLLECTION ---
  GarmentItem(
    id: 'PLZ-201',
    title: 'Designer Kids Plazzo Suit (Embroidered Kurti)',
    category: 'Plazzo',
    packSize: 6,
    wholesalePrice: 320.0,
    imageAsset: 'assets/images/plazzo/plazzo_1.jpeg',
    fabric: 'Georgette Top with Soft Crepe Plazzo & Net Dupatta',
    sizeRange: '22, 24, 26, 28, 30, 32',
    colors: ['Wine', 'Navy Blue', 'Mustard Yellow'],
    badge: 'Trending',
    videoUrl: 'https://www.instagram.com/a_ts_selection/',
  ),
  GarmentItem(
    id: 'PLZ-202',
    title: 'Printed Rayon Party Wear Plazzo Set',
    category: 'Plazzo',
    packSize: 6,
    wholesalePrice: 280.0,
    imageAsset: 'assets/images/plazzo/plazzo_2.jpeg',
    fabric: 'Heavy 14kg Liva Rayon with Foil Print',
    sizeRange: '20, 22, 24, 26',
    colors: ['Teal Green', 'Rani Pink', 'Black'],
    badge: 'Fast Moving',
    videoUrl: 'https://www.instagram.com/a_ts_selection/',
  ),
  GarmentItem(
    id: 'PLZ-203',
    title: 'Festive Sequins Flare Plazzo Suit',
    category: 'Plazzo',
    packSize: 6,
    wholesalePrice: 360.0,
    imageAsset: 'assets/images/plazzo/plazzo_3.jpeg',
    fabric: 'Sequins Embroidery on Soft Chiffon',
    sizeRange: '24, 26, 28, 30',
    colors: ['Maroon', 'Bottle Green', 'Sky Blue'],
    badge: 'Heavy Work',
    videoUrl: 'https://www.instagram.com/a_ts_selection/',
  ),
  GarmentItem(
    id: 'PLZ-204',
    title: 'Casual Daily Wear Cotton Plazzo Set',
    category: 'Plazzo',
    packSize: 12,
    wholesalePrice: 195.0,
    imageAsset: 'assets/images/plazzo/plazzo_4.jpeg',
    fabric: '100% Pure Cambric Cotton with Block Print',
    sizeRange: '18, 20, 22, 24 (Ages 2-5 yrs)',
    colors: ['Assorted Colors & Prints (Pack of 12)'],
    badge: 'Super Saver',
  ),
  GarmentItem(
    id: 'PLZ-205',
    title: 'Traditional Wedding Kids Plazzo Gown Set',
    category: 'Plazzo',
    packSize: 6,
    wholesalePrice: 420.0,
    imageAsset: 'assets/images/plazzo/plazzo_5.jpeg',
    fabric: 'Silk Blend with Zari Coding Work',
    sizeRange: '26, 28, 30, 32',
    colors: ['Peach Pink', 'Pista Green', 'Gold'],
    badge: 'Wedding Wear',
    videoUrl: 'https://www.instagram.com/a_ts_selection/',
  ),

  // --- NEW SHOWROOM PLAZZO COLLECTION (from Desktop Image_Data/Plazao) ---
  GarmentItem(
    id: 'PLZ-301',
    title: 'ATS Festive Mirror Work Plazzo Suit',
    category: 'Plazzo',
    packSize: 6,
    wholesalePrice: 340.0,
    imageAsset: 'assets/images/plazao/plazao_1.jpeg',
    fabric: 'Pure Liva Rayon with Foil Mirror Work Kurti & Soft Crepe Plazzo',
    sizeRange: '20, 22, 24, 26',
    colors: ['Rani Pink', 'Teal Green', 'Mustard Yellow'],
    badge: 'New Arrival',
    videoUrl: 'https://www.instagram.com/a_ts_selection/',
  ),
  GarmentItem(
    id: 'PLZ-302',
    title: 'ATS Embroidered Flare Plazzo Set',
    category: 'Plazzo',
    packSize: 6,
    wholesalePrice: 360.0,
    imageAsset: 'assets/images/plazao/plazao_2.jpeg',
    fabric: 'Heavy Georgette Top with Soft Silk Plazzo & Chiffon Dupatta',
    sizeRange: '22, 24, 26, 28',
    colors: ['Wine Red', 'Navy Blue', 'Bottle Green'],
    badge: 'Bestseller',
    videoUrl: 'https://www.instagram.com/a_ts_selection/',
  ),
  GarmentItem(
    id: 'PLZ-303',
    title: 'ATS Designer Cutwork Kurti & Plazzo',
    category: 'Plazzo',
    packSize: 6,
    wholesalePrice: 380.0,
    imageAsset: 'assets/images/plazao/plazao_3.jpeg',
    fabric: 'Boutique Organza with Cutwork Plazzo Border & Zari Work',
    sizeRange: '24, 26, 28, 30',
    colors: ['Lavender', 'Pista Green', 'Peach'],
    badge: 'ATS Special',
    videoUrl: 'https://www.instagram.com/a_ts_selection/',
  ),
  GarmentItem(
    id: 'PLZ-304',
    title: 'ATS Printed Peplum Kurti Plazzo Suit',
    category: 'Plazzo',
    packSize: 6,
    wholesalePrice: 310.0,
    imageAsset: 'assets/images/plazao/plazao_4.jpeg',
    fabric: 'Heavy 14kg Liva Rayon with Digital Print & Latkan',
    sizeRange: '20, 22, 24, 26',
    colors: ['Assorted Fast Colors (Pack of 6)'],
    badge: 'Fast Moving',
    videoUrl: 'https://www.instagram.com/a_ts_selection/',
  ),
  GarmentItem(
    id: 'PLZ-305',
    title: 'ATS Traditional Bandhani Print Plazzo Set',
    category: 'Plazzo',
    packSize: 6,
    wholesalePrice: 350.0,
    imageAsset: 'assets/images/plazao/plazao_5.jpeg',
    fabric: 'Pure Cambric Cotton Bandhani Print with Gota Patti Border',
    sizeRange: '22, 24, 26, 28, 30',
    colors: ['Red', 'Yellow', 'Royal Blue'],
    badge: 'Festive Wear',
    videoUrl: 'https://www.instagram.com/a_ts_selection/',
  ),
  GarmentItem(
    id: 'PLZ-306',
    title: 'ATS Sharara Style Heavy Flare Plazzo Suit',
    category: 'Plazzo',
    packSize: 6,
    wholesalePrice: 395.0,
    imageAsset: 'assets/images/plazao/plazao_6.jpeg',
    fabric: 'Chinon Silk with Zari Coding Embroidery & Heavy Pleats',
    sizeRange: '24, 26, 28, 30, 32',
    colors: ['Maroon', 'Teal Blue', 'Emerald Green'],
    badge: 'Heavy Work',
    videoUrl: 'https://www.instagram.com/a_ts_selection/',
  ),
  GarmentItem(
    id: 'PLZ-307',
    title: 'ATS Floral Layered Tiered Plazzo Suit',
    category: 'Plazzo',
    packSize: 6,
    wholesalePrice: 330.0,
    imageAsset: 'assets/images/plazao/plazao_7.jpeg',
    fabric: 'Soft Lycra Crepe with Layered Ruffles & Mirror Work',
    sizeRange: '18, 20, 22, 24',
    colors: ['Baby Pink', 'Sky Blue', 'Mint Green'],
    badge: 'Party Wear',
    videoUrl: 'https://www.instagram.com/a_ts_selection/',
  ),
  GarmentItem(
    id: 'PLZ-308',
    title: 'ATS Exclusive Boutique Zari Plazzo Suit',
    category: 'Plazzo',
    packSize: 6,
    wholesalePrice: 410.0,
    imageAsset: 'assets/images/plazao/plazao_8.jpeg',
    fabric: 'Chanderi Silk Top with Plain Raw Silk Plazzo & Banarasi Dupatta',
    sizeRange: '26, 28, 30, 32',
    colors: ['Gold / Cream', 'Wine', 'Navy Blue'],
    badge: 'Premium',
    videoUrl: 'https://www.instagram.com/a_ts_selection/',
  ),
  GarmentItem(
    id: 'PLZ-309',
    title: 'ATS Daily Wear Soft Rayon Plazzo Set',
    category: 'Plazzo',
    packSize: 6,
    wholesalePrice: 290.0,
    imageAsset: 'assets/images/plazao/plazao_9.jpeg',
    fabric: 'Super Soft Breathable Rayon with Thread Work Kurti',
    sizeRange: '20, 22, 24, 26',
    colors: ['Assorted Trending Colors (Pack of 6)'],
    badge: 'Super Saver',
    videoUrl: 'https://www.instagram.com/a_ts_selection/',
  ),

  // --- BOMBAY FROCKS & WESTERN WEAR ---
  GarmentItem(
    id: 'BM-101',
    title: 'Bombay Special Net Princess Barbie Frock',
    category: 'Frocks',
    packSize: 6,
    wholesalePrice: 340.0,
    imageAsset: 'assets/images/plazzo/plazzo_6.jpeg',
    fabric: 'Multi-layer Heavy Net with Satin Inner & Bow Belt',
    sizeRange: '20, 22, 24, 26, 28, 30',
    colors: ['Baby Pink', 'Sky Blue', 'Light Peach'],
    badge: 'Bestseller',
    videoUrl: 'https://www.instagram.com/a_ts_selection/',
  ),
  GarmentItem(
    id: 'BM-102',
    title: 'Bombay Fancy Western Tiered Party Frock',
    category: 'Frocks',
    packSize: 6,
    wholesalePrice: 295.0,
    imageAsset: 'assets/images/plazzo/plazzo_7.jpeg',
    fabric: 'Digital Print Imported Organza with Cotton Lining',
    sizeRange: '18, 20, 22, 24',
    colors: ['Lavender', 'Pista Green', 'Lemon Yellow'],
    badge: 'Western Wear',
    videoUrl: 'https://www.instagram.com/a_ts_selection/',
  ),
  GarmentItem(
    id: 'BM-103',
    title: 'Bombay Designer Boutique Flare Frock',
    category: 'Frocks',
    packSize: 6,
    wholesalePrice: 325.0,
    imageAsset: 'assets/images/plazzo/plazzo_8.jpeg',
    fabric: 'Soft Net with Embroidered Yoke & Satin Flare',
    sizeRange: '20, 22, 24, 26',
    colors: ['Wine Red', 'Royal Blue', 'Onion Pink'],
    badge: 'Party Wear',
    videoUrl: 'https://www.instagram.com/a_ts_selection/',
  ),
  GarmentItem(
    id: 'BM-104',
    title: 'ATS Royal Princess Gown & Frock Set',
    category: 'Frocks',
    packSize: 6,
    wholesalePrice: 380.0,
    imageAsset: 'assets/images/plazzo/plazzo_9.jpeg',
    fabric: 'Heavy Shimmer Net with Multi-tier Pleated Flare',
    sizeRange: '22, 24, 26, 28, 30',
    colors: ['Golden Peach', 'Sky Blue', 'Light Mauve'],
    badge: 'ATS Special',
    videoUrl: 'https://www.instagram.com/a_ts_selection/',
  ),
];

/// Snapshot of an item inside past order history
class WholesaleOrderItem {
  final String id;
  final String title;
  final int packSize;
  final double wholesalePrice;
  final int packs;
  final String imageAsset;

  WholesaleOrderItem({
    required this.id,
    required this.title,
    required this.packSize,
    required this.wholesalePrice,
    required this.packs,
    required this.imageAsset,
  });

  int get pieces => packs * packSize;
  double get total => packs * wholesalePrice * packSize;

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'packSize': packSize,
        'wholesalePrice': wholesalePrice,
        'packs': packs,
        'imageAsset': imageAsset,
      };

  factory WholesaleOrderItem.fromJson(Map<String, dynamic> json) => WholesaleOrderItem(
        id: json['id'] ?? '',
        title: json['title'] ?? '',
        packSize: json['packSize'] ?? 6,
        wholesalePrice: (json['wholesalePrice'] as num?)?.toDouble() ?? 0.0,
        packs: json['packs'] ?? 1,
        imageAsset: json['imageAsset'] ?? '',
      );
}

/// Past Wholesale Order Record
class WholesaleOrderRecord {
  final String orderId;
  final DateTime orderDate;
  final String shopName;
  final String buyerName;
  final String phone;
  final String city;
  String transport;
  final List<WholesaleOrderItem> items;
  final double totalAmount;
  final int totalPacks;
  final int totalPieces;
  String status;
  String lrNumber;

  WholesaleOrderRecord({
    required this.orderId,
    required this.orderDate,
    required this.shopName,
    required this.buyerName,
    required this.phone,
    required this.city,
    required this.transport,
    required this.items,
    required this.totalAmount,
    required this.totalPacks,
    required this.totalPieces,
    this.status = 'Sent to WhatsApp',
    this.lrNumber = '',
  });

  Map<String, dynamic> toJson() => {
        'orderId': orderId,
        'orderDate': orderDate.toIso8601String(),
        'shopName': shopName,
        'buyerName': buyerName,
        'phone': phone,
        'city': city,
        'transport': transport,
        'items': items.map((i) => i.toJson()).toList(),
        'totalAmount': totalAmount,
        'totalPacks': totalPacks,
        'totalPieces': totalPieces,
        'status': status,
        'lrNumber': lrNumber,
      };

  factory WholesaleOrderRecord.fromJson(Map<String, dynamic> json) => WholesaleOrderRecord(
        orderId: json['orderId'] ?? '',
        orderDate: DateTime.tryParse(json['orderDate'] ?? '') ?? DateTime.now(),
        shopName: json['shopName'] ?? '',
        buyerName: json['buyerName'] ?? '',
        phone: json['phone'] ?? '',
        city: json['city'] ?? '',
        transport: json['transport'] ?? '',
        items: ((json['items'] as List?) ?? [])
            .map((i) => WholesaleOrderItem.fromJson(i))
            .toList(),
        totalAmount: (json['totalAmount'] as num?)?.toDouble() ?? 0.0,
        totalPacks: json['totalPacks'] ?? 0,
        totalPieces: json['totalPieces'] ?? 0,
        status: json['status'] ?? 'Sent to WhatsApp',
        lrNumber: json['lrNumber'] ?? '',
      );
}

/// Wholesale Cart & Orders Provider with Local Storage Persistence
class WholesaleCartProvider extends ChangeNotifier {
  static const String _storageKey = 'at_selection_wholesale_cart';

  static const String _localeKey = 'at_selection_app_language';
  String _locale = 'en';
  String get locale => _locale;
  bool get isTelugu => _locale == 'te';

  Future<void> setLanguage(String code) async {
    _locale = code;
    notifyListeners();
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_localeKey, code);
    } catch (_) {}
  }

  Future<void> loadSavedLanguage() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final saved = prefs.getString(_localeKey);
      if (saved == 'en' || saved == 'te') {
        _locale = saved!;
        notifyListeners();
      }
    } catch (_) {}
  }

  String tr(String key) => AppTranslations.tr(_locale, key);

  static const String _ordersKey = 'at_selection_order_history';
  static const String _liveProductsUrl = 'https://www.atselection.in/data/products.json';
  static const String hostedWebUrl = 'https://atselection-app.web.app';
  static const String whatsappPhoneE164 = '919701515477';
  static const String whatsappDisplayPhone = '+91 9701515477';

  final Map<String, int> _items = {};
  final List<WholesaleOrderRecord> _orderHistory = [];
  List<GarmentItem> _catalog = List<GarmentItem>.from(kSampleGarments);
  bool _isCatalogSyncedLive = false;
  bool _isBundledLoaded = false;

  Map<String, int> get items => Map.unmodifiable(_items);
  List<WholesaleOrderRecord> get orderHistory => List.unmodifiable(_orderHistory);
  List<GarmentItem> get catalog => List.unmodifiable(_catalog);
  bool get isCatalogSyncedLive => _isCatalogSyncedLive;
  bool get isBundledLoaded => _isBundledLoaded;

  GarmentItem? findGarmentById(String key) {
    for (final g in _catalog) {
      if (g.uniqueKey == key) return g;
    }
    for (final g in _catalog) {
      if (g.id == key) return g;
    }
    return null;
  }

  String publicPhotoUrlFor(GarmentItem item) {
    final raw = item.imageAsset.trim();
    if (raw.startsWith('http://') || raw.startsWith('https://')) {
      return Uri.encodeFull(raw);
    }
    return Uri.encodeFull('$hostedWebUrl/assets/$raw');
  }

  String encodeOrderToken(GarmentItem item, int packs) {
    final duplicateCount = _catalog.where((g) => g.id == item.id).length;
    final key = duplicateCount > 1 ? item.uniqueKey : item.id;
    return '${Uri.encodeComponent(key)}:$packs';
  }

  String buildSharedOrderUrl(List<MapEntry<GarmentItem, int>> entries) {
    final tokens = entries
        .where((e) => e.value > 0)
        .map((e) => encodeOrderToken(e.key, e.value))
        .join(',');
    return '$hostedWebUrl/?order=$tokens';
  }

  List<MapEntry<GarmentItem, int>> parseSharedOrderParam(String? orderParam) {
    if (orderParam == null || orderParam.trim().isEmpty) return [];
    final results = <MapEntry<GarmentItem, int>>[];
    for (final rawToken in orderParam.split(',')) {
      final token = rawToken.trim();
      final sepIdx = token.lastIndexOf(':');
      if (sepIdx <= 0) continue;
      final rawKey = Uri.decodeComponent(token.substring(0, sepIdx));
      final qty = int.tryParse(token.substring(sepIdx + 1)) ?? 1;
      if (qty <= 0) continue;
      final garment = findGarmentById(rawKey);
      if (garment != null) {
        results.add(MapEntry(garment, qty));
      }
    }
    return results;
  }

  void loadEntriesIntoCart(List<MapEntry<GarmentItem, int>> entries) {
    for (final e in entries) {
      if (e.value > 0) {
        _items[e.key.uniqueKey] = e.value;
      }
    }
    _saveToStorage();
    notifyListeners();
  }

  String buildJdStyleWhatsAppMessage({
    required List<MapEntry<GarmentItem, int>> entries,
    String shopName = '',
    String buyerName = '',
    String phone = '',
    String city = '',
    String transport = '',
  }) {
    final buffer = StringBuffer();
    buffer.writeln('*AT SELECTION - WHOLESALE ORDER INQUIRY*');
    buffer.writeln('Address: City Plaza Complex, Dewan Devdi, Near Madina & High Court, Hyderabad');
    buffer.writeln('Phone: $whatsappDisplayPhone');
    buffer.writeln('Website: https://www.atselection.in');
    buffer.writeln('-----------------------------------');
    if (shopName.trim().isNotEmpty) buffer.writeln('Firm/Shop: ${shopName.trim()}');
    if (buyerName.trim().isNotEmpty) buffer.writeln('Contact: ${buyerName.trim()}');
    if (phone.trim().isNotEmpty) buffer.writeln('Phone: ${phone.trim()}');
    if (city.trim().isNotEmpty) buffer.writeln('Station/City: ${city.trim()}');
    if (transport.trim().isNotEmpty) buffer.writeln('Transport: ${transport.trim()}');
    if (shopName.trim().isNotEmpty ||
        buyerName.trim().isNotEmpty ||
        phone.trim().isNotEmpty ||
        city.trim().isNotEmpty ||
        transport.trim().isNotEmpty) {
      buffer.writeln('-----------------------------------');
    }
    buffer.writeln('ORDERED DESIGNS / ఆర్డర్ వివరాలు:');
    buffer.writeln();

    int index = 1;
    int totalSetsCount = 0;
    int totalPiecesCount = 0;
    double totalEstAmount = 0.0;
    bool anyUnpriced = false;

    for (final entry in entries) {
      final garment = entry.key;
      final packs = entry.value;
      if (packs <= 0) continue;
      final pieces = packs * garment.packSize;
      totalSetsCount += packs;
      totalPiecesCount += pieces;
      if (garment.wholesalePrice > 0) {
        totalEstAmount += garment.packPrice * packs;
      } else {
        anyUnpriced = true;
      }

      final catLabel = garment.normalizedCategory.toUpperCase();
      final setWord = packs == 1 ? 'Set' : 'Sets';
      buffer.writeln('$index) Design: ${garment.id} | $catLabel | Size: ${garment.sizeRange} - $packs $setWord ($pieces Pcs)');
      if (garment.wholesalePrice > 0) {
        buffer.writeln('   Rate: ₹${garment.wholesalePrice.toInt()}/pc (₹${garment.packPrice.toInt()}/set) • Subtotal: ₹${(garment.packPrice * packs).toInt()}');
      }
      buffer.writeln('   📸 Photo: ${publicPhotoUrlFor(garment)}');
      buffer.writeln();
      index++;
    }

    buffer.writeln('Total Sets: $totalSetsCount ${totalSetsCount == 1 ? "Set" : "Sets"} ($totalPiecesCount Pcs)');
    if (totalEstAmount > 0) {
      final extra = anyUnpriced ? ' +' : '';
      buffer.writeln('Estimated Total: ₹${totalEstAmount.toInt()}$extra');
    }
    buffer.writeln();
    buffer.writeln('🖼️ VIEW ALL ORDER PHOTOS TOGETHER:');
    buffer.writeln(buildSharedOrderUrl(entries));
    buffer.writeln('-----------------------------------');
    buffer.writeln('Please confirm stock availability & dispatch timeline.');
    buffer.writeln('దయచేసి స్టాక్ మరియు డిస్పాచ్ వివరాలు చెప్పండి.');

    return buffer.toString();
  }

  String buildWhatsAppShareUrl(String message) {
    return 'https://wa.me/$whatsappPhoneE164?text=${Uri.encodeComponent(message)}';
  }

  /// Opens WhatsApp synchronously from a user tap with [message] pre-filled.
  bool openWhatsAppWithMessage(String message) {
    return openExternalWhatsAppUrl(buildWhatsAppShareUrl(message));
  }

  int countForCategory(String categoryName) {
    if (categoryName == 'All') return _catalog.length;
    return _catalog.where((g) => g.normalizedCategory == categoryName).length;
  }

  String? sampleImageForCategory(String categoryName) {
    for (final g in _catalog) {
      if (categoryName == 'All' || g.normalizedCategory == categoryName) {
        if (g.imageAsset.trim().isNotEmpty) return g.imageAsset;
      }
    }
    return null;
  }

  Future<void> loadCatalog() async {
    try {
      final bundledJson = await rootBundle.loadString('assets/data/products.json');
      _mergeWebsiteProducts(bundledJson);
    } catch (_) {}
    _isBundledLoaded = true;
    notifyListeners();

    try {
      final resp = await http
          .get(Uri.parse('$_liveProductsUrl?t=${DateTime.now().millisecondsSinceEpoch}'))
          .timeout(const Duration(seconds: 10));
      if (resp.statusCode == 200 && resp.body.trim().isNotEmpty) {
        _mergeWebsiteProducts(resp.body);
        _isCatalogSyncedLive = true;
        notifyListeners();
      }
    } catch (_) {}
  }

  void _mergeWebsiteProducts(String jsonStr) {
    final decoded = jsonDecode(jsonStr);
    if (decoded is! List) return;

    final merged = <GarmentItem>[];
    final seenKeys = <String>{};

    // Keep local Crop Top & Choli sets first so recent local uploads stay visible
    for (final localItem in kSampleGarments) {
      if (localItem.normalizedCategory == 'Crop Top & Choli' &&
          seenKeys.add(localItem.uniqueKey.toUpperCase())) {
        merged.add(localItem);
      }
    }

    // Add all live/bundled website products keyed per category so shared design numbers stay intact
    for (final entry in decoded) {
      if (entry is Map<String, dynamic>) {
        final webItem = GarmentItem.fromWebsiteJson(entry);
        if (seenKeys.add(webItem.uniqueKey.toUpperCase())) {
          merged.add(webItem);
        }
      }
    }

    // Keep remaining unique local showroom items at the end
    for (final localItem in kSampleGarments) {
      if (seenKeys.add(localItem.uniqueKey.toUpperCase())) {
        merged.add(localItem);
      }
    }

    if (merged.isNotEmpty) {
      _catalog = merged;
    }
  }

  int get totalPacks => _items.values.fold(0, (sum, count) => sum + count);

  int get totalPieces {
    int count = 0;
    for (var entry in _items.entries) {
      final garment = findGarmentById(entry.key);
      if (garment != null) {
        count += garment.packSize * entry.value;
      }
    }
    return count;
  }

  double get totalBill {
    double total = 0.0;
    for (var entry in _items.entries) {
      final garment = findGarmentById(entry.key);
      if (garment != null && garment.wholesalePrice > 0) {
        total += garment.packPrice * entry.value;
      }
    }
    return total;
  }

  bool get hasUnpricedItems {
    for (var entry in _items.entries) {
      if (entry.value > 0) {
        final garment = findGarmentById(entry.key);
        if (garment != null && garment.wholesalePrice <= 0) {
          return true;
        }
      }
    }
    return false;
  }

  List<MapEntry<GarmentItem, int>> get cartEntries {
    final list = <MapEntry<GarmentItem, int>>[];
    for (var entry in _items.entries) {
      if (entry.value > 0) {
        final garment = findGarmentById(entry.key);
        if (garment != null) {
          list.add(MapEntry(garment, entry.value));
        }
      }
    }
    return list;
  }

  int getPacksFor(String garmentId) => _items[garmentId] ?? 0;

  void addPack(String garmentId) {
    _items[garmentId] = (_items[garmentId] ?? 0) + 1;
    _saveToStorage();
    notifyListeners();
  }

  void removePack(String garmentId) {
    if (_items.containsKey(garmentId) && _items[garmentId]! > 0) {
      _items[garmentId] = _items[garmentId]! - 1;
      if (_items[garmentId] == 0) {
        _items.remove(garmentId);
      }
      _saveToStorage();
      notifyListeners();
    }
  }

  void setPacks(String garmentId, int count) {
    if (count <= 0) {
      _items.remove(garmentId);
    } else {
      _items[garmentId] = count;
    }
    _saveToStorage();
    notifyListeners();
  }

  void clearCart() {
    _items.clear();
    _saveToStorage();
    notifyListeners();
  }

  void saveOrder(WholesaleOrderRecord order) {
    _orderHistory.insert(0, order);
    _saveOrdersToStorage();
    notifyListeners();
  }

  void reorder(WholesaleOrderRecord order) {
    for (var item in order.items) {
      _items[item.id] = (_items[item.id] ?? 0) + item.packs;
    }
    _saveToStorage();
    notifyListeners();
  }

  void deleteOrder(String orderId) {
    _orderHistory.removeWhere((o) => o.orderId == orderId);
    _saveOrdersToStorage();
    notifyListeners();
  }

  void updateOrderBilty(
    String orderId, {
    required String transport,
    required String lrNumber,
    required String status,
  }) {
    for (final order in _orderHistory) {
      if (order.orderId == orderId) {
        order.transport = transport.trim();
        order.lrNumber = lrNumber.trim();
        order.status = status;
        _saveOrdersToStorage();
        notifyListeners();
        return;
      }
    }
  }

  Future<void> _saveToStorage() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_storageKey, jsonEncode(_items));
  }

  Future<void> _saveOrdersToStorage() async {
    final prefs = await SharedPreferences.getInstance();
    final list = _orderHistory.map((o) => o.toJson()).toList();
    await prefs.setString(_ordersKey, jsonEncode(list));
  }

  Future<void> loadSavedCart() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_storageKey);
    if (raw != null) {
      try {
        final Map<String, dynamic> decoded = jsonDecode(raw);
        _items.clear();
        decoded.forEach((key, value) {
          _items[key] = value as int;
        });
        notifyListeners();
      } catch (_) {}
    }
  }

  Future<void> loadSavedOrders() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_ordersKey);
    if (raw != null) {
      try {
        final List<dynamic> decoded = jsonDecode(raw);
        _orderHistory.clear();
        for (var item in decoded) {
          _orderHistory.add(WholesaleOrderRecord.fromJson(item));
        }
        notifyListeners();
      } catch (_) {}
    }
  }
}


class AppCustomScrollBehavior extends MaterialScrollBehavior {
  const AppCustomScrollBehavior();

  @override
  Set<PointerDeviceKind> get dragDevices => {
    PointerDeviceKind.touch,
    PointerDeviceKind.mouse,
    PointerDeviceKind.trackpad,
    PointerDeviceKind.stylus,
    PointerDeviceKind.unknown,
  };
}

class ATSelectionApp extends StatelessWidget {
  const ATSelectionApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ATS - AT Selection Wholesale',
      debugShowCheckedModeBanner: false,
      scrollBehavior: const AppCustomScrollBehavior(),
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFB71C1C),
          primary: const Color(0xFFB71C1C),
          secondary: const Color(0xFFFFB300),
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF8B0000), // Royal Deep Burgundy / Red
          foregroundColor: Colors.white,
          centerTitle: false,
          elevation: 2,
        ),
      ),
      home: Builder(
        builder: (context) {
          final otp = context.watch<OtpAccessProvider>();
          final cart = context.watch<WholesaleCartProvider>();
          if (otp.isInitializing) {
            return const Scaffold(
              backgroundColor: Color(0xFFFDFBF7),
              body: Center(
                child: CircularProgressIndicator(color: Color(0xFF8B0000)),
              ),
            );
          }
          if (otp.showOwnerDesk) {
            return OwnerOtpDeskScreen(otpProvider: otp);
          }
          if (!otp.isUnlocked) {
            return OtpAccessGateScreen(
              otpProvider: otp,
              isTelugu: cart.isTelugu,
              onToggleLanguage: () =>
                  cart.setLanguage(cart.isTelugu ? 'en' : 'te'),
            );
          }
          return const MainNavigationShell();
        },
      ),
    );
  }
}

/// Main Navigation Shell with Bottom Navigation Bar
class MainNavigationShell extends StatefulWidget {
  const MainNavigationShell({super.key});

  @override
  State<MainNavigationShell> createState() => _MainNavigationShellState();
}

class _MainNavigationShellState extends State<MainNavigationShell> {
  int _currentIndex = 0;
  bool _handledSharedOrder = false;

  final List<Widget> _pages = const [
    WholesaleCatalogScreen(),
    WholesaleTransportTrackScreen(),
    WholesaleOrderReviewScreen(),
    WholesaleOrderHistoryScreen(),
  ];

  void _checkSharedOrderQuery(WholesaleCartProvider cart) {
    if (_handledSharedOrder || !kIsWeb || !cart.isBundledLoaded) return;
    final orderParam = Uri.base.queryParameters['order'];
    if (orderParam == null || orderParam.trim().isEmpty) {
      _handledSharedOrder = true;
      return;
    }
    final sharedEntries = cart.parseSharedOrderParam(orderParam);
    _handledSharedOrder = true;
    if (sharedEntries.isEmpty) return;

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      _showSharedOrderGalleryDialog(context, cart, sharedEntries);
    });
  }

  void _showSharedOrderGalleryDialog(
    BuildContext context,
    WholesaleCartProvider cart,
    List<MapEntry<GarmentItem, int>> entries,
  ) {
    final totalSets = entries.fold<int>(0, (s, e) => s + e.value);
    final totalPcs = entries.fold<int>(0, (s, e) => s + (e.key.packSize * e.value));

    showDialog(
      context: context,
      builder: (ctx) => Dialog(
        insetPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 20),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        clipBehavior: Clip.antiAlias,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              color: const Color(0xFF8B0000),
              padding: const EdgeInsets.fromLTRB(14, 10, 6, 10),
              child: Row(
                children: [
                  const Icon(Icons.collections, color: Colors.amber, size: 20),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          cart.tr('shared_gallery_title'),
                          style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 15),
                        ),
                        Text(
                          '${entries.length} ${cart.tr('designs_word')} • $totalSets ${cart.tr('sets_word')} ($totalPcs ${cart.tr('pcs_short')})',
                          style: const TextStyle(color: Colors.white70, fontSize: 11),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close, color: Colors.white),
                    onPressed: () => Navigator.pop(ctx),
                  ),
                ],
              ),
            ),
            Flexible(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxHeight: 480),
                child: GridView.builder(
                  padding: const EdgeInsets.all(10),
                  shrinkWrap: true,
                  gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                    maxCrossAxisExtent: 220,
                    childAspectRatio: 0.68,
                    crossAxisSpacing: 8,
                    mainAxisSpacing: 8,
                  ),
                  itemCount: entries.length,
                  itemBuilder: (gridCtx, idx) {
                    final item = entries[idx].key;
                    final qty = entries[idx].value;
                    return InkWell(
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => GarmentDetailScreen(garment: item)),
                      ),
                      child: Card(
                        elevation: 2,
                        clipBehavior: Clip.antiAlias,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                          side: const BorderSide(color: Color(0xFFEBDCCB)),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Expanded(
                              child: buildAppGarmentImage(
                                item.imageAsset,
                                fit: BoxFit.contain,
                              ),
                            ),
                            Container(
                              color: Colors.amber.shade50,
                              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 5),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    '${item.id} • $qty ${qty == 1 ? cart.tr('set_word') : cart.tr('sets_word')}',
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(
                                      fontSize: 11,
                                      fontWeight: FontWeight.bold,
                                      color: Color(0xFF8B0000),
                                    ),
                                  ),
                                  Text(
                                    item.sizeRange,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(fontSize: 9.5, color: Colors.grey.shade700),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 6, 12, 12),
              child: Row(
                children: [
                  TextButton(
                    onPressed: () => Navigator.pop(ctx),
                    child: Text(cart.tr('close')),
                  ),
                  const Spacer(),
                  ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF8B0000),
                      foregroundColor: Colors.white,
                    ),
                    icon: const Icon(Icons.add_shopping_cart, size: 16),
                    label: Text(cart.tr('load_all_cart')),
                    onPressed: () {
                      cart.loadEntriesIntoCart(entries);
                      Navigator.pop(ctx);
                      setState(() => _currentIndex = 2);
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(cart.tr('loaded_into_cart')),
                          backgroundColor: const Color(0xFF15803D),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final cart = context.watch<WholesaleCartProvider>();
    _checkSharedOrderQuery(cart);

    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: _pages,
      ),
      bottomNavigationBar: NavigationBar(
        height: 62,
        selectedIndex: _currentIndex,
        onDestinationSelected: (idx) => setState(() => _currentIndex = idx),
        indicatorColor: Colors.amber.shade200,
        destinations: [
          NavigationDestination(
            icon: const Icon(Icons.storefront_outlined),
            selectedIcon: const Icon(Icons.storefront, color: Color(0xFF8B0000)),
            label: cart.tr('catalog'),
          ),
          NavigationDestination(
            icon: const Icon(Icons.local_shipping_outlined),
            selectedIcon: const Icon(Icons.local_shipping, color: Color(0xFF8B0000)),
            label: cart.tr('track_tab'),
          ),
          NavigationDestination(
            icon: Badge(
              isLabelVisible: cart.totalPacks > 0,
              label: Text('${cart.totalPacks}'),
              child: const Icon(Icons.shopping_bag_outlined),
            ),
            selectedIcon: Badge(
              isLabelVisible: cart.totalPacks > 0,
              label: Text('${cart.totalPacks}'),
              child: const Icon(Icons.shopping_bag, color: Color(0xFF8B0000)),
            ),
            label: cart.tr('cart_review'),
          ),
          NavigationDestination(
            icon: Badge(
              isLabelVisible: cart.orderHistory.isNotEmpty,
              backgroundColor: Colors.blueGrey,
              label: Text('${cart.orderHistory.length}'),
              child: const Icon(Icons.receipt_long_outlined),
            ),
            selectedIcon: const Icon(Icons.receipt_long, color: Color(0xFF8B0000)),
            label: cart.tr('order_history'),
          ),
        ],
      ),
    );
  }
}

/// Wholesale Catalog Screen with Circular Stories & Myntra/WholesaleBox layout
class WholesaleCatalogScreen extends StatefulWidget {
  const WholesaleCatalogScreen({super.key});

  @override
  State<WholesaleCatalogScreen> createState() => _WholesaleCatalogScreenState();
}

class _WholesaleCatalogScreenState extends State<WholesaleCatalogScreen> {

  void _showLanguageDialog(BuildContext context, WholesaleCartProvider cart) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Row(
          children: [
            Icon(Icons.translate, color: Color(0xFF8B0000)),
            SizedBox(width: 10),
            Text('Language / భాష', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
              title: const Text('English', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              subtitle: const Text('Default interface'),
              trailing: !cart.isTelugu ? const Icon(Icons.check_circle, color: Color(0xFF8B0000), size: 28) : null,
              tileColor: !cart.isTelugu ? Colors.red.shade50 : null,
              onTap: () {
                cart.setLanguage('en');
                Navigator.pop(ctx);
              },
            ),
            const SizedBox(height: 8),
            ListTile(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
              title: const Text('తెలుగు (Telugu)', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              subtitle: const Text('తెలుగులో కేటలాగ్ & ఆర్డర్లు'),
              trailing: cart.isTelugu ? const Icon(Icons.check_circle, color: Color(0xFF8B0000), size: 28) : null,
              tileColor: cart.isTelugu ? Colors.red.shade50 : null,
              onTap: () {
                cart.setLanguage('te');
                Navigator.pop(ctx);
              },
            ),
          ],
        ),
      ),
    );
  }

  String _selectedCategory = 'All';
  String _selectedSize = 'All';
  String _searchQuery = '';
  final TextEditingController _searchController = TextEditingController();

  final List<Map<String, dynamic>> _storyCategories = [
    {'name': 'All', 'icon': Icons.auto_awesome, 'key': 'all_sets', 'short_key': 'all_short'},
    {'name': 'Frock & Dresses', 'icon': Icons.girl, 'key': 'frocks', 'short_key': 'frocks_short'},
    {'name': 'Crop Top & Choli', 'icon': Icons.checkroom, 'key': 'crop_top', 'short_key': 'crop_top_short'},
    {'name': 'Western Wear', 'icon': Icons.style, 'key': 'western_wear', 'short_key': 'western_short'},
    {'name': 'Plazo & Sharara', 'icon': Icons.dry_cleaning, 'key': 'plazzo', 'short_key': 'plazzo_short'},
    {'name': 'Pattu & Ethnic', 'icon': Icons.diamond, 'key': 'pattu_ethnic', 'short_key': 'pattu_short'},
    {'name': '2Pc Set', 'icon': Icons.layers, 'key': 'two_pc_set', 'short_key': 'two_pc_short'},
    {'name': 'Half Sharees', 'icon': Icons.star, 'key': 'half_sharees', 'short_key': 'half_sharees_short'},
  ];

  List<String> _availableSizesFor(List<GarmentItem> catalog, String category) {
    final categoryItems = category == 'All'
        ? catalog
        : catalog.where((g) => g.normalizedCategory == category);
    final unique = <String>{};
    for (final g in categoryItems) {
      if (g.sizeTag.isNotEmpty) {
        unique.add(g.sizeTag.toLowerCase());
      }
    }
    final sorted = unique.toList()
      ..sort((a, b) {
        if (a == 'free size') return 1;
        if (b == 'free size') return -1;
        return a.compareTo(b);
      });
    return ['All', ...sorted];
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _showSessionAccessDialog(
    BuildContext context,
    OtpAccessProvider otp,
    bool isTelugu,
  ) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        title: Row(
          children: [
            const Icon(Icons.verified_user, color: Color(0xFF16A34A)),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                isTelugu ? 'ధృవీకరించిన యాక్సెస్' : 'Verified OTP Access',
                style: const TextStyle(fontSize: 15.5),
              ),
            ),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              otp.isOwnerOverrideUnlocked
                  ? 'Owner: ${OtpAccessProvider.ownerEmail}'
                  : 'Mobile: ${OtpAccessProvider.formatDisplayPhone(otp.verifiedPhone)}',
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 6),
            Text(
              otp.isOwnerOverrideUnlocked
                  ? 'Full Owner Access'
                  : 'Role: ${otp.verifiedRole.toUpperCase()} • ${otp.verifiedDurationHours} Hrs Plan',
            ),
            const SizedBox(height: 4),
            Text(
              'Remaining: ${otp.remainingTimeFormatted}',
              style: const TextStyle(
                color: Color(0xFF15803D),
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text(isTelugu ? 'మూసివేయండి' : 'Close'),
          ),
          if (otp.isOwnerSignedIn)
            OutlinedButton.icon(
              onPressed: () {
                Navigator.pop(ctx);
                otp.openOwnerDesk();
              },
              icon: const Icon(Icons.admin_panel_settings, size: 16),
              label: const Text('Owner Desk'),
            ),
          ElevatedButton.icon(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF8B0000),
              foregroundColor: Colors.white,
            ),
            onPressed: () async {
              Navigator.pop(ctx);
              if (otp.isOwnerSignedIn) {
                await otp.signOutOwner();
              }
              await otp.lockSession();
            },
            icon: const Icon(Icons.lock, size: 16),
            label: Text(isTelugu ? 'లాక్ చేయండి' : 'Lock App'),
          ),
        ],
      ),
    );
  }

  void _showShowroomInfo() {
    final cart = context.read<WholesaleCartProvider>();
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Row(
          children: [
            const Icon(Icons.storefront, color: Color(0xFF8B0000)),
            const SizedBox(width: 8),
            Expanded(
              child: Text(cart.tr('showroom_info_title'), style: const TextStyle(fontSize: 15)),
            ),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(cart.tr('showroom_address_label'), style: const TextStyle(fontWeight: FontWeight.bold)),
            const Text('City Plaza Complex, Dewan Devdi, Near Madina & High Court, Hyderabad, Telangana'),
            const SizedBox(height: 10),
            Text(cart.tr('showroom_phone_label'), style: const TextStyle(fontWeight: FontWeight.bold)),
            const Text(WholesaleCartProvider.whatsappDisplayPhone),
            const SizedBox(height: 10),
            Text(cart.tr('showroom_website_label'), style: const TextStyle(fontWeight: FontWeight.bold)),
            const Text('https://www.atselection.in • @a_ts_selection'),
            const SizedBox(height: 10),
            Text(cart.tr('showroom_policy_label'), style: const TextStyle(fontWeight: FontWeight.bold)),
            Text(cart.tr('showroom_policy_body')),
            const SizedBox(height: 10),
            const Text('Privacy Policy:', style: TextStyle(fontWeight: FontWeight.bold)),
            const SelectableText(
              'https://atselection-app.web.app/privacy.html',
              style: TextStyle(fontSize: 12, color: Color(0xFF8B0000)),
            ),
          ],
        ),
        actions: [
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF8B0000), foregroundColor: Colors.white),
            onPressed: () => Navigator.pop(ctx),
            child: Text(cart.tr('close')),
          ),
        ],
      ),
    );
  }

  String _categoryKeyFor(String categoryName) {
    for (final cat in _storyCategories) {
      if (cat['name'] == categoryName) {
        return cat['key'] as String? ?? 'all_sets';
      }
    }
    return 'all_sets';
  }

  void _selectCategory(WholesaleCartProvider cart, String catName) {
    final nextSizes = _availableSizesFor(cart.catalog, catName);
    setState(() {
      _selectedCategory = catName;
      if (_selectedSize != 'All' && !nextSizes.contains(_selectedSize.toLowerCase())) {
        _selectedSize = 'All';
      }
    });
  }

  void _openQuickWhatsAppOrder(
    BuildContext context,
    WholesaleCartProvider cart,
    GarmentItem item,
  ) {
    if (cart.getPacksFor(item.uniqueKey) == 0) {
      cart.addPack(item.uniqueKey);
    }
    final packs = cart.getPacksFor(item.uniqueKey);
    final msg = cart.buildJdStyleWhatsAppMessage(entries: [MapEntry(item, packs)]);
    cart.openWhatsAppWithMessage(msg);

    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(cart.tr('whatsapp_opening_toast')),
        backgroundColor: const Color(0xFF15803D),
        duration: const Duration(seconds: 4),
        action: SnackBarAction(
          label: cart.tr('send_whatsapp_now'),
          textColor: Colors.white,
          onPressed: () => cart.openWhatsAppWithMessage(msg),
        ),
      ),
    );
  }

  Widget _buildAtsBrandLogo({required double size, bool showBorder = true}) {
    final logo = ClipOval(
      child: Transform.scale(
        scale: 1.14,
        child: Image.asset(
          'assets/images/ats/ats_logo.jpg',
          fit: BoxFit.cover,
          width: size,
          height: size,
        ),
      ),
    );
    if (!showBorder) return logo;
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: Colors.black,
        border: Border.all(color: const Color(0xFFFFD54F), width: 1.5),
      ),
      child: logo,
    );
  }

  Widget _buildStoryCircle(
    BuildContext context,
    WholesaleCartProvider cart,
    Map<String, dynamic> cat, {
    double width = 72,
  }) {
    final catName = cat['name'] as String;
    final isSelected = _selectedCategory == catName;
    final count = cart.countForCategory(catName);
    final sampleImg = catName == 'All' ? null : cart.sampleImageForCategory(catName);

    return SizedBox(
      width: width,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(12),
          mouseCursor: SystemMouseCursors.click,
          onTap: () => _selectCategory(cart, catName),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 2, horizontal: 2),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 52,
                  height: 52,
                  padding: const EdgeInsets.all(2.2),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: isSelected ? const Color(0xFF8B0000) : const Color(0xFFD4AF37),
                      width: isSelected ? 2.4 : 1.7,
                    ),
                    boxShadow: isSelected
                        ? [
                            BoxShadow(
                              color: const Color(0xFF8B0000).withValues(alpha: 0.25),
                              blurRadius: 6,
                              offset: const Offset(0, 2),
                            ),
                          ]
                        : null,
                  ),
                  child: ClipOval(
                    child: catName == 'All' || sampleImg == null
                        ? _buildAtsBrandLogo(size: 48, showBorder: false)
                        : buildAppGarmentImage(
                            sampleImg,
                            fit: BoxFit.cover,
                            alignment: const Alignment(0, -0.45),
                            width: 48,
                            height: 48,
                            placeholderIconSize: 20,
                          ),
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  cart.tr(cat['short_key'] as String? ?? 'all_short'),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 9.6,
                    fontWeight: isSelected ? FontWeight.w800 : FontWeight.bold,
                    color: isSelected ? const Color(0xFF8B0000) : Colors.black87,
                  ),
                ),
                Text(
                  '$count ${cart.tr('designs_word')}',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 8.6,
                    fontWeight: FontWeight.w600,
                    color: isSelected ? const Color(0xFF8B0000) : const Color(0xFFB45309),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final cart = context.watch<WholesaleCartProvider>();
    final availableSizes = _availableSizesFor(cart.catalog, _selectedCategory);
    final normalizedSelectedSize = _selectedSize == 'All' ? 'All' : _selectedSize.toLowerCase();
    final activeSize = availableSizes.contains(normalizedSelectedSize)
        ? normalizedSelectedSize
        : 'All';

    final filteredGarments = cart.catalog.where((g) {
      final matchesCategory =
          _selectedCategory == 'All' || g.normalizedCategory == _selectedCategory;
      final matchesSize =
          activeSize == 'All' || g.sizeTag.toLowerCase() == activeSize;
      final q = _searchQuery.trim().toLowerCase();
      final matchesQuery = q.isEmpty ||
          g.id.toLowerCase().contains(q) ||
          g.title.toLowerCase().contains(q) ||
          g.normalizedCategory.toLowerCase().contains(q) ||
          g.fabric.toLowerCase().contains(q) ||
          g.sizeRange.toLowerCase().contains(q) ||
          g.colors.any((c) => c.toLowerCase().contains(q));
      return matchesCategory && matchesSize && matchesQuery;
    }).toList();

    return Scaffold(
      backgroundColor: const Color(0xFFFDFBF7),
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            // Royal Maroon & Gold Brand Header (Compact & Overflow-Safe)
            Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFF8B0000), Color(0xFF5C0000)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              padding: const EdgeInsets.fromLTRB(10, 7, 6, 7),
              child: Row(
                children: [
                  _buildAtsBrandLogo(size: 38),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          cart.tr('app_title'),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 0.7,
                            fontSize: 14.5,
                          ),
                        ),
                        Text(
                          cart.tr('tagline'),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(fontSize: 9.8, color: Colors.white70),
                        ),
                      ],
                    ),
                  ),
                  InkWell(
                    borderRadius: BorderRadius.circular(12),
                    onTap: () => _showSessionAccessDialog(
                      context,
                      context.read<OtpAccessProvider>(),
                      cart.isTelugu,
                    ),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
                      decoration: BoxDecoration(
                        color: const Color(0xFF14532D).withValues(alpha: 0.9),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: const Color(0xFF4ADE80), width: 0.8),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(Icons.verified_user, size: 11, color: Color(0xFF86EFAC)),
                          const SizedBox(width: 3),
                          Text(
                            cart.tr('verified_b2b'),
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 9.5,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(width: 5),
                  Material(
                    color: Colors.amber.shade100,
                    borderRadius: BorderRadius.circular(16),
                    child: InkWell(
                      borderRadius: BorderRadius.circular(16),
                      mouseCursor: SystemMouseCursors.click,
                      onTap: () => _showLanguageDialog(context, cart),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(Icons.g_translate, size: 13, color: Color(0xFF8B0000)),
                            const SizedBox(width: 3),
                            Text(
                              cart.isTelugu ? 'తెలుగు' : 'English',
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 11,
                                color: Color(0xFF8B0000),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  IconButton(
                    visualDensity: VisualDensity.compact,
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(minWidth: 30, minHeight: 30),
                    tooltip: 'Showroom Info',
                    icon: const Icon(Icons.info_outline, color: Colors.white, size: 19),
                    onPressed: _showShowroomInfo,
                  ),
                ],
              ),
            ),

            // Prominent Always-Visible Search Bar
            Padding(
              padding: const EdgeInsets.fromLTRB(10, 7, 10, 4),
              child: Container(
                height: 36,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: const Color(0xFFE0D2C0)),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.04),
                      blurRadius: 4,
                      offset: const Offset(0, 1),
                    ),
                  ],
                ),
                child: TextField(
                  controller: _searchController,
                  style: const TextStyle(fontSize: 12.5),
                  onChanged: (val) => setState(() => _searchQuery = val),
                  decoration: InputDecoration(
                    hintText: cart.tr('search_bar_hint'),
                    hintStyle: TextStyle(color: Colors.grey.shade500, fontSize: 12),
                    prefixIcon: const Icon(Icons.search, size: 18, color: Color(0xFF8B0000)),
                    suffixIcon: _searchQuery.isNotEmpty
                        ? IconButton(
                            icon: const Icon(Icons.close, size: 16),
                            onPressed: () {
                              _searchController.clear();
                              setState(() => _searchQuery = '');
                            },
                          )
                        : null,
                    border: InputBorder.none,
                    isDense: true,
                    contentPadding: const EdgeInsets.symmetric(vertical: 8),
                  ),
                ),
              ),
            ),

            // Circular Garment-Photo Category Stories Row
            Container(
              height: 88,
              color: const Color(0xFFFDFBF7),
              child: LayoutBuilder(
                builder: (context, constraints) {
                  if (constraints.maxWidth >= 660) {
                    return Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: _storyCategories
                          .map((cat) => _buildStoryCircle(context, cart, cat, width: 78))
                          .toList(),
                    );
                  }
                  return ListView.separated(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    itemCount: _storyCategories.length,
                    separatorBuilder: (context, idx) => const SizedBox(width: 4),
                    itemBuilder: (context, idx) =>
                        _buildStoryCircle(context, cart, _storyCategories[idx], width: 72),
                  );
                },
              ),
            ),

            // Dynamic Size Ratio Filter Strip
            SizedBox(
              height: 32,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 2),
                itemCount: availableSizes.length,
                separatorBuilder: (context, idx) => const SizedBox(width: 5),
                itemBuilder: (context, idx) {
                  final size = availableSizes[idx];
                  final isSelected = activeSize == size;
                  final label = size == 'All' ? cart.tr('all_sizes') : size.toUpperCase();
                  return Material(
                    color: isSelected ? const Color(0xFF8B0000) : Colors.white,
                    borderRadius: BorderRadius.circular(14),
                    child: InkWell(
                      borderRadius: BorderRadius.circular(14),
                      mouseCursor: SystemMouseCursors.click,
                      onTap: () => setState(() => _selectedSize = size),
                      child: Container(
                        alignment: Alignment.center,
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 2),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(
                            color: isSelected ? const Color(0xFF8B0000) : const Color(0xFFD7C8B6),
                          ),
                        ),
                        child: Text(
                          label,
                          style: TextStyle(
                            fontSize: 10.5,
                            fontWeight: FontWeight.bold,
                            color: isSelected ? Colors.white : Colors.black87,
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 4),

            // Catalog Grid
            Expanded(
              child: filteredGarments.isEmpty
                  ? Center(
                      child: Padding(
                        padding: const EdgeInsets.all(24.0),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.search_off, size: 64, color: Colors.grey.shade400),
                            const SizedBox(height: 12),
                            Text(
                              _searchQuery.trim().isNotEmpty
                                  ? '${cart.tr('no_garments_for')} "$_searchQuery"'
                                  : '${cart.tr('no_garments_match')} ${cart.tr(_categoryKeyFor(_selectedCategory))}${activeSize != 'All' ? ' (${activeSize.toUpperCase()})' : ''}',
                              textAlign: TextAlign.center,
                              style: TextStyle(fontSize: 14.5, color: Colors.grey.shade700),
                            ),
                            const SizedBox(height: 14),
                            ElevatedButton.icon(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xFF8B0000),
                                foregroundColor: Colors.white,
                              ),
                              onPressed: () {
                                setState(() {
                                  _selectedCategory = 'All';
                                  _selectedSize = 'All';
                                  _searchController.clear();
                                  _searchQuery = '';
                                });
                              },
                              icon: const Icon(Icons.refresh, size: 16),
                              label: Text(cart.tr('reset_filters')),
                            ),
                          ],
                        ),
                      ),
                    )
                  : GridView.builder(
                      padding: const EdgeInsets.fromLTRB(8, 2, 8, 10),
                      gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                        maxCrossAxisExtent: 280,
                        childAspectRatio: 0.63,
                        crossAxisSpacing: 8,
                        mainAxisSpacing: 8,
                      ),
                      itemCount: filteredGarments.length,
                      itemBuilder: (context, index) {
                        final item = filteredGarments[index];
                        final packsInCart = cart.getPacksFor(item.uniqueKey);

                        return InkWell(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => GarmentDetailScreen(garment: item),
                              ),
                            );
                          },
                          borderRadius: BorderRadius.circular(12),
                          child: Card(
                            elevation: 2,
                            shadowColor: Colors.black26,
                            clipBehavior: Clip.antiAlias,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                              side: const BorderSide(color: Color(0xFFEBDCCB)),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                // Pure Image only (Rate, code and fabric already printed on image)
                                Expanded(
                                  child: Container(
                                    color: Colors.white,
                                    child: Hero(
                                      tag: 'garment_image_${item.uniqueKey}',
                                      child: buildAppGarmentImage(
                                        item.imageAsset,
                                        fit: BoxFit.contain,
                                        alignment: Alignment.center,
                                      ),
                                    ),
                                  ),
                                ),

                                // Dual WhatsApp Order + Compact Set Stepper (Inspired by reference layout)
                                Padding(
                                  padding: const EdgeInsets.fromLTRB(5, 4, 5, 6),
                                  child: Row(
                                    children: [
                                      Expanded(
                                        flex: 10,
                                        child: SizedBox(
                                          height: 30,
                                          child: ElevatedButton.icon(
                                            style: ElevatedButton.styleFrom(
                                              backgroundColor: const Color(0xFF16A34A),
                                              foregroundColor: Colors.white,
                                              elevation: 0,
                                              padding: const EdgeInsets.symmetric(horizontal: 4),
                                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(7)),
                                            ),
                                            icon: const Icon(Icons.chat_bubble_outline, size: 12.5),
                                            label: Text(
                                              cart.tr('order_btn'),
                                              maxLines: 1,
                                              overflow: TextOverflow.ellipsis,
                                              style: const TextStyle(fontSize: 10.5, fontWeight: FontWeight.bold),
                                            ),
                                            onPressed: () => _openQuickWhatsAppOrder(context, cart, item),
                                          ),
                                        ),
                                      ),
                                      const SizedBox(width: 5),
                                      Expanded(
                                        flex: 12,
                                        child: Container(
                                          height: 30,
                                          decoration: BoxDecoration(
                                            color: packsInCart > 0 ? Colors.amber.shade50 : Colors.white,
                                            borderRadius: BorderRadius.circular(7),
                                            border: Border.all(
                                              color: packsInCart > 0 ? const Color(0xFF8B0000) : const Color(0xFFD6C7B4),
                                              width: packsInCart > 0 ? 1.3 : 1.0,
                                            ),
                                          ),
                                          child: Row(
                                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                            children: [
                                              InkWell(
                                                borderRadius: BorderRadius.circular(6),
                                                onTap: packsInCart > 0 ? () => cart.removePack(item.uniqueKey) : null,
                                                child: Padding(
                                                  padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 4),
                                                  child: Icon(
                                                    Icons.remove,
                                                    size: 14,
                                                    color: packsInCart > 0 ? const Color(0xFF8B0000) : Colors.grey.shade400,
                                                  ),
                                                ),
                                              ),
                                              Expanded(
                                                child: InkWell(
                                                  onTap: () => cart.addPack(item.uniqueKey),
                                                  child: Center(
                                                    child: Text(
                                                      packsInCart == 0
                                                          ? '+ ${cart.tr('add_btn')}'
                                                          : '$packsInCart ${packsInCart == 1 ? cart.tr('set_word') : cart.tr('sets_word')}',
                                                      maxLines: 1,
                                                      overflow: TextOverflow.ellipsis,
                                                      style: TextStyle(
                                                        fontSize: 10.2,
                                                        fontWeight: FontWeight.bold,
                                                        color: packsInCart > 0 ? const Color(0xFF8B0000) : Colors.black87,
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              ),
                                              InkWell(
                                                borderRadius: BorderRadius.circular(6),
                                                onTap: () => cart.addPack(item.uniqueKey),
                                                child: const Padding(
                                                  padding: EdgeInsets.symmetric(horizontal: 5, vertical: 4),
                                                  child: Icon(Icons.add, size: 14, color: Color(0xFF16A34A)),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Wholesale Order Review & WhatsApp Export Screen
class WholesaleOrderReviewScreen extends StatefulWidget {
  const WholesaleOrderReviewScreen({super.key});

  @override
  State<WholesaleOrderReviewScreen> createState() => _WholesaleOrderReviewScreenState();
}

class _WholesaleOrderReviewScreenState extends State<WholesaleOrderReviewScreen> {
  final _buyerNameController = TextEditingController();
  final _shopNameController = TextEditingController();
  final _cityController = TextEditingController();
  final _phoneController = TextEditingController();
  final _transportController = TextEditingController();

  static const String _buyerPrefsKey = 'at_selection_buyer_details';

  @override
  void initState() {
    super.initState();
    _loadSavedBuyerDetails();
  }

  @override
  void dispose() {
    _buyerNameController.dispose();
    _shopNameController.dispose();
    _cityController.dispose();
    _phoneController.dispose();
    _transportController.dispose();
    super.dispose();
  }

  Future<void> _loadSavedBuyerDetails() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_buyerPrefsKey);
    if (raw != null) {
      try {
        final Map<String, dynamic> data = jsonDecode(raw);
        setState(() {
          _shopNameController.text = data['shop'] ?? '';
          _buyerNameController.text = data['name'] ?? '';
          _cityController.text = data['city'] ?? '';
          _phoneController.text = data['phone'] ?? '';
          _transportController.text = data['transport'] ?? '';
        });
      } catch (_) {}
    }
  }

  Future<void> _saveBuyerDetails() async {
    final prefs = await SharedPreferences.getInstance();
    final data = {
      'shop': _shopNameController.text.trim(),
      'name': _buyerNameController.text.trim(),
      'city': _cityController.text.trim(),
      'phone': _phoneController.text.trim(),
      'transport': _transportController.text.trim(),
    };
    await prefs.setString(_buyerPrefsKey, jsonEncode(data));
  }

  String _generateWhatsAppMessage(WholesaleCartProvider cart) {
    return cart.buildJdStyleWhatsAppMessage(
      entries: cart.cartEntries,
      shopName: _shopNameController.text,
      buyerName: _buyerNameController.text,
      phone: _phoneController.text,
      city: _cityController.text,
      transport: _transportController.text,
    );
  }

  void _recordAndExportOrder(BuildContext context, WholesaleCartProvider cart) {
    _saveBuyerDetails();
    final message = _generateWhatsAppMessage(cart);

    final orderRecord = WholesaleOrderRecord(
      orderId: 'ATS-${DateTime.now().millisecondsSinceEpoch.toString().substring(7)}',
      orderDate: DateTime.now(),
      shopName: _shopNameController.text.trim().isEmpty ? 'Direct Retailer' : _shopNameController.text.trim(),
      buyerName: _buyerNameController.text.trim(),
      phone: _phoneController.text.trim(),
      city: _cityController.text.trim(),
      transport: _transportController.text.trim(),
      totalAmount: cart.totalBill,
      totalPacks: cart.totalPacks,
      totalPieces: cart.totalPieces,
      items: cart.cartEntries
          .map(
            (e) => WholesaleOrderItem(
              id: e.key.id,
              title: e.key.title,
              packSize: e.key.packSize,
              wholesalePrice: e.key.wholesalePrice,
              packs: e.value,
              imageAsset: e.key.imageAsset,
            ),
          )
          .toList(),
    );

    cart.saveOrder(orderRecord);
    cart.openWhatsAppWithMessage(message);

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        title: Row(
          children: [
            const Icon(Icons.mark_chat_read, color: Colors.green),
            const SizedBox(width: 8),
            Expanded(
              child: Text(cart.tr('whatsapp_order_title'), style: const TextStyle(fontSize: 16)),
            ),
          ],
        ),
        content: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              '#${orderRecord.orderId} • ${cart.tr('order_archived_hint')}',
              style: const TextStyle(fontSize: 13, color: Colors.black87),
            ),
            const SizedBox(height: 10),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: const Color(0xFFF0FDF4),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: const Color(0xFFBBF7D0)),
              ),
              child: Text(
                '${orderRecord.totalPacks} ${cart.tr('packs_word')} (${orderRecord.totalPieces} ${cart.tr('pieces_word')})\n${WholesaleCartProvider.whatsappDisplayPhone}',
                style: const TextStyle(
                  fontSize: 12.5,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF166534),
                ),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text(cart.tr('close')),
          ),
          OutlinedButton.icon(
            style: OutlinedButton.styleFrom(
              foregroundColor: const Color(0xFF8B0000),
              side: const BorderSide(color: Color(0xFF8B0000)),
            ),
            icon: const Icon(Icons.restart_alt, size: 17),
            label: Text(cart.tr('clear_cart_done')),
            onPressed: () {
              cart.clearCart();
              Navigator.pop(ctx);
              if (context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('#${orderRecord.orderId} • ${cart.tr('cart_cleared_next')}'),
                    backgroundColor: const Color(0xFF8B0000),
                    duration: const Duration(seconds: 4),
                  ),
                );
              }
            },
          ),
          ElevatedButton.icon(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.green.shade700,
              foregroundColor: Colors.white,
            ),
            icon: const Icon(Icons.send, size: 17),
            label: Text(cart.tr('send_whatsapp_now')),
            onPressed: () {
              cart.openWhatsAppWithMessage(message);
              Navigator.pop(ctx);
            },
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final cart = context.watch<WholesaleCartProvider>();
    final entries = cart.cartEntries;

    return Scaffold(
      appBar: AppBar(
        title: Text(cart.tr('order_review_title')),
        actions: [
          if (entries.isNotEmpty)
            IconButton(
              tooltip: cart.tr('clear_cart_tooltip'),
              icon: const Icon(Icons.delete_outline),
              onPressed: () {
                showDialog(
                  context: context,
                  builder: (ctx) => AlertDialog(
                    title: Text(cart.tr('clear_cart_title')),
                    content: Text(cart.tr('clear_cart_msg')),
                    actions: [
                      TextButton(onPressed: () => Navigator.pop(ctx), child: Text(cart.tr('cancel'))),
                      TextButton(
                        onPressed: () {
                          cart.clearCart();
                          Navigator.pop(ctx);
                        },
                        child: Text(cart.tr('clear_all'), style: const TextStyle(color: Colors.red)),
                      ),
                    ],
                  ),
                );
              },
            ),
        ],
      ),
      body: entries.isEmpty
          ? Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.shopping_bag_outlined, size: 70, color: Colors.grey.shade400),
                    const SizedBox(height: 12),
                    Text(
                      cart.tr('empty_cart'),
                      textAlign: TextAlign.center,
                      style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      cart.tr('empty_cart_sub'),
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.grey.shade600),
                    ),
                  ],
                ),
              ),
            )
          : SingleChildScrollView(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Retailer & Dispatch Details Card
                  Card(
                    elevation: 2,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              const Icon(Icons.store, color: Color(0xFF8B0000), size: 20),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  cart.tr('retailer_dispatch_title'),
                                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13.5),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 10),
                          Row(
                            children: [
                              Expanded(
                                child: TextField(
                                  controller: _shopNameController,
                                  decoration: InputDecoration(
                                    labelText: cart.tr('shop_firm_name'),
                                    isDense: true,
                                    border: const OutlineInputBorder(),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: TextField(
                                  controller: _cityController,
                                  decoration: InputDecoration(
                                    labelText: cart.tr('city_station'),
                                    isDense: true,
                                    border: const OutlineInputBorder(),
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          Row(
                            children: [
                              Expanded(
                                child: TextField(
                                  controller: _buyerNameController,
                                  decoration: InputDecoration(
                                    labelText: cart.tr('contact_person'),
                                    isDense: true,
                                    border: const OutlineInputBorder(),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: TextField(
                                  controller: _phoneController,
                                  keyboardType: TextInputType.phone,
                                  decoration: InputDecoration(
                                    labelText: cart.tr('phone_number'),
                                    isDense: true,
                                    border: const OutlineInputBorder(),
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          TextField(
                            controller: _transportController,
                            decoration: InputDecoration(
                              labelText: cart.tr('preferred_transport'),
                              isDense: true,
                              border: const OutlineInputBorder(),
                              hintText: cart.tr('transport_hint'),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 14),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(cart.tr('order_items'), style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                      Text('${entries.length} ${cart.tr('designs_word')}', style: TextStyle(color: Colors.grey.shade600, fontSize: 13)),
                    ],
                  ),
                  const SizedBox(height: 8),

                  // Cart Line Items List
                  ListView.separated(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: entries.length,
                    separatorBuilder: (context, idx) => const SizedBox(height: 8),
                    itemBuilder: (context, index) {
                      final item = entries[index].key;
                      final packs = entries[index].value;
                      final pieces = packs * item.packSize;

                      return Card(
                        elevation: 1.5,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                        child: Padding(
                          padding: const EdgeInsets.all(8),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(6),
                                child: Container(
                                  width: 70,
                                  height: 85,
                                  color: Colors.grey.shade100,
                                  child: buildAppGarmentImage(
                                    item.imageAsset,
                                    fit: BoxFit.contain,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        Container(
                                          padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 2),
                                          decoration: BoxDecoration(
                                            color: Colors.black87,
                                            borderRadius: BorderRadius.circular(4),
                                          ),
                                          child: Text(
                                            item.id,
                                            style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold),
                                          ),
                                        ),
                                        const SizedBox(width: 6),
                                        Expanded(
                                          child: Text(
                                            item.title,
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                                          ),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 10),
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(
                                          '$packs ${cart.tr('pack_unit_plural')}',
                                          style: const TextStyle(
                                            color: Color(0xFF8B0000),
                                            fontWeight: FontWeight.bold,
                                            fontSize: 14,
                                          ),
                                        ),
                                        Row(
                                          children: [
                                            IconButton(
                                              icon: const Icon(Icons.remove_circle_outline, color: Colors.red, size: 20),
                                              padding: EdgeInsets.zero,
                                              constraints: const BoxConstraints(),
                                              onPressed: () => cart.removePack(item.uniqueKey),
                                            ),
                                            Padding(
                                              padding: const EdgeInsets.symmetric(horizontal: 8),
                                              child: Text(
                                                '$packs ${cart.tr('pk_short')} ($pieces ${cart.tr('pcs_short')})',
                                                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
                                              ),
                                            ),
                                            IconButton(
                                              icon: const Icon(Icons.add_circle_outline, color: Colors.green, size: 20),
                                              padding: EdgeInsets.zero,
                                              constraints: const BoxConstraints(),
                                              onPressed: () => cart.addPack(item.uniqueKey),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),

                  const SizedBox(height: 16),

                  // Bill Breakdown Card
                  Card(
                    color: Colors.amber.shade50,
                    elevation: 1,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                    child: Padding(
                      padding: const EdgeInsets.all(14),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(cart.tr('bill_summary'), style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                          const Divider(),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(cart.tr('total_packs_label')),
                              Text('${cart.totalPacks} ${cart.tr('packs_word')}', style: const TextStyle(fontWeight: FontWeight.bold)),
                            ],
                          ),
                          const SizedBox(height: 4),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(cart.tr('total_garment_pcs')),
                              Text('${cart.totalPieces} ${cart.tr('pieces_word')}', style: const TextStyle(fontWeight: FontWeight.bold)),
                            ],
                          ),
                          const SizedBox(height: 4),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(cart.tr('transport_parcel_est')),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Text(
                                  cart.totalPieces == 0
                                      ? cart.tr('zero_boxes')
                                      : '~${(cart.totalPieces / 36).ceil()} ${cart.tr('box_word')} (${cart.totalPieces} ${cart.tr('pcs_short')}) • RTC / VRL / BMTC',
                                  textAlign: TextAlign.end,
                                  style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.indigo, fontSize: 11.5),
                                ),
                              ),
                            ],
                          ),
                          const Divider(),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: Text(cart.tr('est_order_total'), style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                              ),
                              Text(
                                cart.totalBill > 0
                                    ? '₹${cart.totalBill.toInt()}${cart.hasUnpricedItems ? " +" : ""}'
                                    : cart.tr('rate_as_per_poster_full'),
                                style: const TextStyle(color: Color(0xFF8B0000), fontWeight: FontWeight.bold, fontSize: 16),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  // WhatsApp Order Action Button
                  SizedBox(
                    width: double.infinity,
                    height: 48,
                    child: ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green.shade700,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                      ),
                      icon: const Icon(Icons.share),
                      label: Text(
                        cart.tr('confirm_send_whatsapp'),
                        style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
                      ),
                      onPressed: () => _recordAndExportOrder(context, cart),
                    ),
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
    );
  }
}

/// Transport Bilty (LR) & Dispatch Tracker Screen
class WholesaleTransportTrackScreen extends StatefulWidget {
  const WholesaleTransportTrackScreen({super.key});

  @override
  State<WholesaleTransportTrackScreen> createState() => _WholesaleTransportTrackScreenState();
}

class _WholesaleTransportTrackScreenState extends State<WholesaleTransportTrackScreen> {
  final _lrController = TextEditingController();
  final _shopCityController = TextEditingController();
  String _selectedCarrier = 'VRL Logistics';

  static const List<String> _carriers = [
    'VRL Logistics',
    'TSRTC / APSRTC Cargo',
    'Navata Transport',
    'Kranthi Transport',
    'Patel Roadways',
    'BMTC / Private',
    'DTDC Courier',
  ];

  static const List<Map<String, String>> _carrierPortals = [
    {'name': 'VRL Logistics', 'url': 'https://www.vrllogistics.com/'},
    {'name': 'Navata Transport', 'url': 'https://www.navata.com/'},
    {'name': 'TSRTC Cargo', 'url': 'https://www.tsrtc.telangana.gov.in/'},
    {'name': 'DTDC Courier', 'url': 'https://www.dtdc.in/'},
  ];

  @override
  void dispose() {
    _lrController.dispose();
    _shopCityController.dispose();
    super.dispose();
  }

  void _openBiltyInquiryDialog(
    BuildContext context,
    WholesaleCartProvider cart, {
    String? lrOrOrder,
    String? shopCity,
    String? carrier,
  }) {
    final ref = (lrOrOrder ?? _lrController.text).trim();
    final party = (shopCity ?? _shopCityController.text).trim();
    final transport = (carrier ?? _selectedCarrier).trim();

    final msg = '*AT SELECTION - TRANSPORT BILTY / LR INQUIRY*\n'
        'Showroom: City Plaza Complex, Dewan Devdi, Hyderabad\n'
        'Phone: ${WholesaleCartProvider.whatsappDisplayPhone}\n'
        '-----------------------------------\n'
        '• Order ID / Bilty (LR) No.: ${ref.isEmpty ? "Please check recent dispatch" : ref}\n'
        '${party.isNotEmpty ? "• Shop / Station: $party\n" : ""}'
        '• Transport Service: $transport\n'
        '-----------------------------------\n'
        'Please share Transport Bilty (LR) copy & parcel dispatch status.\n'
        'దయచేసి బిల్టీ (LR) ఫోటో మరియు పార్శిల్ డిస్పాచ్ వివరాలు పంపండి.';
    cart.openWhatsAppWithMessage(msg);

    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(cart.tr('whatsapp_opening_toast')),
        backgroundColor: const Color(0xFF15803D),
        duration: const Duration(seconds: 4),
        action: SnackBarAction(
          label: cart.tr('send_whatsapp_now'),
          textColor: Colors.white,
          onPressed: () => cart.openWhatsAppWithMessage(msg),
        ),
      ),
    );
  }

  void _showEditBiltyDialog(
    BuildContext context,
    WholesaleCartProvider cart,
    WholesaleOrderRecord order,
  ) {
    String transportVal = order.transport.isNotEmpty ? order.transport : _selectedCarrier;
    String lrVal = order.lrNumber;
    const statuses = [
      'Sent to WhatsApp',
      'Dispatched • Bilty Ready',
      'In Transit',
      'Delivered',
    ];
    String chosenStatus = statuses.contains(order.status) ? order.status : statuses.first;

    showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (stCtx, setDialogState) => AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          title: Text('${order.orderId} • ${cart.tr('add_update_bilty')}', style: const TextStyle(fontSize: 15)),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                initialValue: transportVal,
                onChanged: (v) => transportVal = v,
                decoration: InputDecoration(
                  labelText: cart.tr('transport_name_field'),
                  isDense: true,
                  border: const OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 10),
              TextFormField(
                initialValue: lrVal,
                onChanged: (v) => lrVal = v,
                decoration: InputDecoration(
                  labelText: cart.tr('bilty_no_field'),
                  isDense: true,
                  border: const OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 10),
              DropdownButtonFormField<String>(
                initialValue: chosenStatus,
                decoration: InputDecoration(
                  labelText: cart.tr('dispatch_status_field'),
                  isDense: true,
                  border: const OutlineInputBorder(),
                ),
                items: statuses
                    .map((s) => DropdownMenuItem<String>(value: s, child: Text(s, style: const TextStyle(fontSize: 13))))
                    .toList(),
                onChanged: (val) {
                  if (val != null) setDialogState(() => chosenStatus = val);
                },
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: Text(cart.tr('cancel')),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF8B0000),
                foregroundColor: Colors.white,
              ),
              onPressed: () {
                cart.updateOrderBilty(
                  order.orderId,
                  transport: transportVal,
                  lrNumber: lrVal,
                  status: chosenStatus,
                );
                Navigator.pop(ctx);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(cart.tr('bilty_saved_toast')),
                    backgroundColor: const Color(0xFF15803D),
                  ),
                );
              },
              child: Text(cart.tr('save_bilty')),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final cart = context.watch<WholesaleCartProvider>();
    final orders = cart.orderHistory;

    return Scaffold(
      backgroundColor: const Color(0xFFFDFBF7),
      appBar: AppBar(
        title: Text(cart.tr('track_title')),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Bilty / LR Quick Inquiry Card
            Card(
              elevation: 2,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
                side: const BorderSide(color: Color(0xFFEBDCCB)),
              ),
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Icon(Icons.local_shipping, color: Color(0xFF8B0000), size: 20),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            cart.tr('track_title'),
                            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(
                      cart.tr('track_sub'),
                      style: TextStyle(fontSize: 12, color: Colors.grey.shade700),
                    ),
                    const SizedBox(height: 10),
                    TextField(
                      controller: _lrController,
                      decoration: InputDecoration(
                        labelText: cart.tr('lr_number_label'),
                        isDense: true,
                        border: const OutlineInputBorder(),
                        prefixIcon: const Icon(Icons.confirmation_number_outlined, size: 18),
                      ),
                    ),
                    const SizedBox(height: 8),
                    TextField(
                      controller: _shopCityController,
                      decoration: InputDecoration(
                        labelText: cart.tr('shop_station_label'),
                        isDense: true,
                        border: const OutlineInputBorder(),
                        prefixIcon: const Icon(Icons.store_outlined, size: 18),
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      cart.tr('select_carrier'),
                      style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 6),
                    Wrap(
                      spacing: 6,
                      runSpacing: 6,
                      children: _carriers.map((carrier) {
                        final isSelected = _selectedCarrier == carrier;
                        return Material(
                          color: isSelected ? const Color(0xFF8B0000) : Colors.amber.shade50,
                          borderRadius: BorderRadius.circular(16),
                          child: InkWell(
                            borderRadius: BorderRadius.circular(16),
                            onTap: () => setState(() => _selectedCarrier = carrier),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                              child: Text(
                                carrier,
                                style: TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.bold,
                                  color: isSelected ? Colors.white : Colors.black87,
                                ),
                              ),
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                    const SizedBox(height: 12),
                    SizedBox(
                      width: double.infinity,
                      height: 44,
                      child: ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF16A34A),
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                        ),
                        icon: const Icon(Icons.chat_bubble_outline, size: 18),
                        label: Text(
                          cart.tr('request_bilty_wa'),
                          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13.5),
                        ),
                        onPressed: () => _openBiltyInquiryDialog(context, cart),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 14),

            // Saved Order Dispatches & Bilty Numbers
            Text(
              cart.tr('saved_dispatches'),
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14.5, color: Color(0xFF8B0000)),
            ),
            const SizedBox(height: 8),
            if (orders.isEmpty)
              Card(
                color: Colors.white,
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Row(
                    children: [
                      Icon(Icons.inventory_2_outlined, color: Colors.grey.shade500),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          cart.tr('no_dispatches_yet'),
                          style: TextStyle(fontSize: 12, color: Colors.grey.shade700),
                        ),
                      ),
                    ],
                  ),
                ),
              )
            else
              ...orders.map((order) {
                final isDispatched = order.lrNumber.isNotEmpty || order.status != 'Sent to WhatsApp';
                return Card(
                  margin: const EdgeInsets.only(bottom: 10),
                  elevation: 1.5,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(order.orderId, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                              decoration: BoxDecoration(
                                color: isDispatched ? Colors.green.shade50 : Colors.amber.shade50,
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                  color: isDispatched ? Colors.green.shade600 : Colors.amber.shade700,
                                ),
                              ),
                              child: Text(
                                order.status,
                                style: TextStyle(
                                  fontSize: 10.5,
                                  fontWeight: FontWeight.bold,
                                  color: isDispatched ? Colors.green.shade800 : Colors.brown,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '${order.shopName}${order.city.isNotEmpty ? " • ${order.city}" : ""} • ${order.totalPacks} ${cart.tr('packs_word')} (${order.totalPieces} ${cart.tr('pcs_short')})',
                          style: TextStyle(fontSize: 12, color: Colors.grey.shade700),
                        ),
                        const SizedBox(height: 6),
                        Row(
                          children: [
                            const Icon(Icons.local_shipping_outlined, size: 15, color: Color(0xFF8B0000)),
                            const SizedBox(width: 5),
                            Expanded(
                              child: Text(
                                '${order.transport.isNotEmpty ? order.transport : "Transport TBD"}${order.lrNumber.isNotEmpty ? " • LR/Bilty: ${order.lrNumber}" : ""}',
                                style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            Expanded(
                              child: OutlinedButton.icon(
                                icon: const Icon(Icons.edit_note, size: 16),
                                label: Text(cart.tr('add_update_bilty'), style: const TextStyle(fontSize: 11.5)),
                                onPressed: () => _showEditBiltyDialog(context, cart, order),
                              ),
                            ),
                            const SizedBox(width: 8),
                            ElevatedButton.icon(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xFF16A34A),
                                foregroundColor: Colors.white,
                              ),
                              icon: const Icon(Icons.chat_bubble_outline, size: 14),
                              label: Text(cart.tr('order_btn'), style: const TextStyle(fontSize: 11.5)),
                              onPressed: () => _openBiltyInquiryDialog(
                                context,
                                cart,
                                lrOrOrder: order.lrNumber.isNotEmpty ? '${order.orderId} / LR ${order.lrNumber}' : order.orderId,
                                shopCity: '${order.shopName}${order.city.isNotEmpty ? " (${order.city})" : ""}',
                                carrier: order.transport.isNotEmpty ? order.transport : _selectedCarrier,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                );
              }),

            const SizedBox(height: 12),

            // Official Carrier Website Portals
            Card(
              color: Colors.amber.shade50,
              elevation: 1,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      cart.tr('carrier_portals_title'),
                      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12.5, color: Colors.brown),
                    ),
                    const SizedBox(height: 6),
                    ..._carrierPortals.map(
                      (portal) => Padding(
                        padding: const EdgeInsets.symmetric(vertical: 2),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Text(
                                '${portal['name']}: ${portal['url']}',
                                style: const TextStyle(fontSize: 11.5),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            IconButton(
                              visualDensity: VisualDensity.compact,
                              icon: const Icon(Icons.copy, size: 16, color: Color(0xFF8B0000)),
                              onPressed: () async {
                                await Clipboard.setData(ClipboardData(text: portal['url']!));
                                if (context.mounted) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text('${portal['name']} ${cart.tr('link_copied_toast')}'),
                                      backgroundColor: const Color(0xFF8B0000),
                                    ),
                                  );
                                }
                              },
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Wholesale Order History Screen with 1-Tap Re-Order
class WholesaleOrderHistoryScreen extends StatelessWidget {
  const WholesaleOrderHistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cart = context.watch<WholesaleCartProvider>();
    final orders = cart.orderHistory;

    return Scaffold(
      appBar: AppBar(
        title: Text(cart.tr('past_orders_title')),
      ),
      body: orders.isEmpty
          ? Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.history_toggle_off, size: 70, color: Colors.grey.shade400),
                    const SizedBox(height: 12),
                    Text(
                      cart.tr('no_past_orders'),
                      textAlign: TextAlign.center,
                      style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      cart.tr('past_orders_hint'),
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.grey.shade600),
                    ),
                  ],
                ),
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: orders.length,
              itemBuilder: (context, index) {
                final order = orders[index];
                final dateFormatted =
                    '${order.orderDate.day}/${order.orderDate.month}/${order.orderDate.year} • ${order.orderDate.hour.toString().padLeft(2, '0')}:${order.orderDate.minute.toString().padLeft(2, '0')}';

                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  elevation: 2,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  child: ExpansionTile(
                    tilePadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                    leading: CircleAvatar(
                      backgroundColor: const Color(0xFF8B0000),
                      child: Text(
                        '${order.totalPacks}',
                        style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                      ),
                    ),
                    title: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(order.orderId, style: const TextStyle(fontWeight: FontWeight.bold)),
                        Text(
                          '₹${order.totalAmount.toInt()}',
                          style: const TextStyle(color: Color(0xFF8B0000), fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 4),
                        Text('${order.shopName} • ${order.city}'),
                        Text(dateFormatted, style: const TextStyle(fontSize: 11, color: Colors.grey)),
                      ],
                    ),
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(14.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Divider(),
                            Text(cart.tr('items_in_order'), style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                            const SizedBox(height: 6),
                            ...order.items.map(
                              (item) => Padding(
                                padding: const EdgeInsets.symmetric(vertical: 4),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Expanded(
                                      child: Text(
                                        '• [${item.id}] ${item.title} (${item.packs} ${cart.tr('pk_short')} = ${item.pieces} ${cart.tr('pcs_short')})',
                                        style: const TextStyle(fontSize: 12),
                                      ),
                                    ),
                                    Text('₹${item.total.toInt()}', style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600)),
                                  ],
                                ),
                              ),
                            ),
                            const Divider(height: 18),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text('${cart.tr('total_prefix')} ${order.totalPacks} ${cart.tr('packs_word')} • ${order.totalPieces} ${cart.tr('pieces_word')}',
                                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
                                Text('₹${order.totalAmount.toInt()}',
                                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: Color(0xFF8B0000))),
                              ],
                            ),
                            const SizedBox(height: 12),
                            Row(
                              children: [
                                Expanded(
                                  child: OutlinedButton.icon(
                                    icon: const Icon(Icons.replay, size: 16),
                                    label: Text(cart.tr('reorder_packs'), style: const TextStyle(fontSize: 12)),
                                    onPressed: () {
                                      cart.reorder(order);
                                      ScaffoldMessenger.of(context).showSnackBar(
                                        SnackBar(
                                          content: Text('${order.orderId} (${order.totalPacks} ${cart.tr('packs_word')}) ${cart.tr('added_to_cart_toast')}'),
                                          backgroundColor: Colors.green.shade800,
                                        ),
                                      );
                                    },
                                  ),
                                ),
                                const SizedBox(width: 8),
                                IconButton(
                                  icon: const Icon(Icons.delete_outline, color: Colors.red),
                                  tooltip: cart.tr('delete_record'),
                                  onPressed: () => cart.deleteOrder(order.orderId),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
    );
  }
}

/// Wholesale Garment Detail Screen with Zoom & Video Option
class GarmentDetailScreen extends StatelessWidget {
  final GarmentItem garment;

  const GarmentDetailScreen({super.key, required this.garment});

  @override
  Widget build(BuildContext context) {
    final cart = context.watch<WholesaleCartProvider>();
    final packs = cart.getPacksFor(garment.uniqueKey);

    return Scaffold(
      appBar: AppBar(
        title: Text(garment.id),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 450,
              width: double.infinity,
              color: Colors.black,
              child: Hero(
                tag: 'garment_image_${garment.uniqueKey}',
                child: InteractiveViewer(
                  // Allows pinch-to-zoom into embroidery and pleats!
                  child: buildAppGarmentImage(
                    garment.imageAsset,
                    fit: BoxFit.contain,
                    placeholderIconSize: 60,
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Chip(
                        label: Text(garment.badge),
                        backgroundColor: Colors.amber.shade100,
                        avatar: const Icon(Icons.verified, size: 16, color: Colors.brown),
                      ),
                      Text(
                        cart.isTelugu
                            ? 'ప్యాక్: సెట్‌కు ${garment.packSize} పీసులు'
                            : 'Pack: ${garment.packSize} pcs per set',
                        style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.brown),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    garment.title,
                    style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),

                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.amber.shade50,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: Colors.amber.shade300),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        Column(
                          children: [
                            Text(cart.tr('wholesale_piece_rate'), style: const TextStyle(fontSize: 12, color: Colors.grey)),
                            Text(
                              garment.wholesalePrice > 0
                                  ? '₹${garment.wholesalePrice.toInt()}'
                                  : cart.tr('rate_as_per_poster'),
                              style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold, color: Color(0xFF8B0000)),
                            ),
                          ],
                        ),
                        const VerticalDivider(width: 20),
                        Column(
                          children: [
                            Text(cart.tr('one_full_set_pack'), style: const TextStyle(fontSize: 12, color: Colors.grey)),
                            Text(
                              garment.wholesalePrice > 0
                                  ? '₹${garment.packPrice.toInt()}'
                                  : '${garment.packSize} ${cart.tr('pcs_set_suffix')}',
                              style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 16),
                  Text(cart.tr('wholesale_specs'), style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                  const SizedBox(height: 6),
                  ListTile(
                    dense: true,
                    contentPadding: EdgeInsets.zero,
                    leading: const Icon(Icons.checkroom, color: Color(0xFF8B0000)),
                    title: Text(cart.tr('fabric')),
                    subtitle: Text(garment.fabric),
                  ),
                  ListTile(
                    dense: true,
                    contentPadding: EdgeInsets.zero,
                    leading: const Icon(Icons.straighten, color: Color(0xFF8B0000)),
                    title: Text(cart.tr('size_set_in_pack')),
                    subtitle: Text(garment.sizeRange),
                  ),
                  ListTile(
                    dense: true,
                    contentPadding: EdgeInsets.zero,
                    leading: const Icon(Icons.palette, color: Color(0xFF8B0000)),
                    title: Text(cart.tr('color_assortment')),
                    subtitle: Text(garment.colors.join(', ')),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(color: Colors.black.withValues(alpha: 0.08), blurRadius: 6, offset: const Offset(0, -3))
          ],
        ),
        child: SafeArea(
          child: Row(
            children: [
              Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.remove_circle, color: Colors.red),
                    onPressed: packs > 0 ? () => cart.removePack(garment.uniqueKey) : null,
                  ),
                  Text('$packs ${cart.tr('packs_word')}', style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
                  IconButton(
                    icon: const Icon(Icons.add_circle, color: Colors.green),
                    onPressed: () => cart.addPack(garment.uniqueKey),
                  ),
                ],
              ),
              const Spacer(),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF8B0000),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                ),
                onPressed: () {
                  if (packs == 0) cart.addPack(garment.uniqueKey);
                  Navigator.pop(context);
                },
                child: Text(packs == 0 ? cart.tr('add_one_pack_cart') : cart.tr('done')),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
