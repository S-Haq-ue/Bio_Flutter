import 'package:flutter/material.dart';
import 'package:haq_wt_u_nd_2_know/data/models/experience.dart';
import 'package:haq_wt_u_nd_2_know/data/models/project.dart';
import 'package:icons_plus/icons_plus.dart';
import '../../core/theme/app_colors.dart';

List<String> navBarItems = [
  "Profile",
  // "Skills",
  "Projects",
  "Education",
  "Contact",
];

// List<Map> skills = [
//   {
//     "name": "Flutter",
//     "logo": const Image(image: AssetImage('assets/images/flutter.png')),
//   },
//   {
//     "name": "Firebase",
//     "logo": const Image(image: AssetImage('assets/images/firebase.png')),
//   },
//   {
//     "name": "HTML",
//     "logo": const Image(image: AssetImage('assets/images/html5.png')),
//   },
//   {
//     "name": "CSS",
//     "logo": const Image(image: AssetImage('assets/images/css3.png')),
//   },
//   {
//     "name": "javaScript",
//     "logo": const Image(image: AssetImage('assets/images/javascript.png')),
//   },
//   {
//     "name": "java",
//     "logo": const Image(image: AssetImage('assets/images/java.png')),
//   },
//   {
//     "name": "python",
//     "logo": const Image(image: AssetImage('assets/images/python.png')),
//   },
//   {
//     "name": "Burp Suit",
//     "logo": const Image(image: AssetImage('assets/images/burp_suit.png')),
//   }
// ];
//
// List<Map> skillsPlatform = [
//   {
//     "name": "Android Developer",
//     "logo": const Image(image: AssetImage('assets/images/android.png')),
//   },
//   {
//     "name": "iOS Developer",
//     "logo": const Icon(
//       Bootstrap.apple,
//       size: 20,
//       color: AppColors.textSecondary,
//     ),
//   },
//   {
//     "name": "Web Developer",
//     "logo": const Icon(
//       Bootstrap.browser_chrome,
//       size: 20,
//       color: AppColors.textSecondary,
//     ),
//   },
//   {
//     "name": "Penetration Testing",
//     "logo": const Icon(
//       Bootstrap.bug_fill,
//       size: 20,
//       color: AppColors.textSecondary,
//     ),
//   },
// ];
const List<Experience> experiences = [
  Experience(
    role: 'Software Engineer',
    company: 'Infolitz Software Pvt Ltd',
    location: 'Kochi, Kerala',
    duration: 'December 2024 – December 2026',
    isCurrent: true,
    highlights: [
      'Built and shipped cross-platform Android and iOS apps in Flutter using a feature-first MVVM structure with Provider & Bloc.',
      'Integrated IoT devices over BLE with stable background connections and OTA firmware updates (flutter_mcumgr), alongside AI-driven voice features including Speech-to-Text (STT) and Text-to-Speech (TTS)',
      'Managed multiple Flutter SDK versions with FVM, reviewed Git pull requests, and published production builds to Google Play Console, App Store Connect, and TestFlight.',
    ],
  ),
  Experience(
    role: 'Flutter Developer',
    company: 'Ponnus Online Media',
    location: 'Malappuram, Kerala',
    duration: '2023 – 2024',
    highlights: [
      'Converted Figma designs into responsive Flutter screens and connected REST APIs using Provider for clean state and data handling.',
      'Built reusable UI widgets, handled form validations, and fixed layout issues across different Android and iOS screen sizes.',
      'Collaborated with backend developers and designers on feature updates, testing, and Play Store release builds.',
    ],
  ),
];

const List<Project> projects = [
  Project(
    title: 'EV Route Charger',
    category: 'eMobility Service Provider',
    role: 'Software Engineer',
    client: 'EV Route Charger',
    description: 'An AI-assisted EV route planner and charging application.',
    detailedDescription:
        'EV trip planning and charging application designed for seamless long-distance and urban travel. The platform provides live trip tracking, post-trip summaries, bookmarking for favourite routes and stations, and dual list/map discovery of nearby chargers with direct Google Maps Navigation. Can manage multiple vehicles, top up an in-app digital wallet to pay for charging sessions, monitor live charging progress, and download itemised session receipts. Additionally, a hands-free voice command mode built with speech_to_text and flutter_tts enables drivers to navigate the app and hear spoken route and station updates safely while driving.',
    tools: [
      'Flutter',
      'Dart',
      'Provider',
      'FCM',
      'REST API',
      'MSG91 OTP SDK',
      'flutter_map',
      'flutter_TTS',
      'speech_to_text',
      'Codex'
    ],
    highlights: [
      'AI-assisted EV trip planning',
      'Live trip tracking',
      'EV charging progress',
      'Hands-free voice commands'
    ],
    imageUrl: 'assets/images/ev.png',
  ),
  Project(
    title: 'Ster X',
    category: 'Medical Disinfection Tablet Application',
    role: 'Software Engineer',
    client: 'Juxtasim Technologies Private Limited',
    description: 'A tablet application for operating medical-grade disinfection hardware over BLE.',
    detailedDescription:
        'A tablet application for controlling clinical disinfection units over BLE. It orchestrates timed disinfection cycles across states, including Idle, Escape Time, Preheating, Buffer, Active Disinfection, and hardware or human-presence pauses, with real-time status feedback. Local role-based access control separates Administrators (room configuration and account provisioning) from Operators (cycle execution and monitoring). Credentials and cycle audit logs are stored securely in an offline local database with a history screen for viewing and exporting logs.',
    tools: ['Flutter', 'Dart', 'Provider', 'SQLite', 'BLE', 'Share plus', 'Codex'],
    highlights: [
      'Role-based access control',
      'Local database storage',
      'History logs export functionality',
      'Pre-timed disinfection cycle'
    ],
    imageUrl: 'assets/images/sterx.png',
  ),
  Project(
    title: 'Coer Ring App',
    category: 'HealthTech, IoT & Telemetry',
    role: 'Software Engineer',
    client: 'Coer Systems',
    description: 'A wearable companion application for smart rings and bands that tracks biometric sensor data',
    detailedDescription:
        'A wearable health monitoring application supporting seamless BLE pairing and communication with smart rings and bands. The app visualizes live biometric readings, lets users customise hardware parameters through device settings, and executes Over-The-Air (OTA) firmware upgrades by downloading firmware packages from cloud APIs. Collected data are synchronised to backend databases via REST APIs, while a dedicated alert module highlights abnormal sensor thresholds and health warnings.',
    tools: ['Flutter', 'Dart', 'Provider', 'REST API', 'SQLite', 'flutter_mcumgr', 'Copilot', 'Codex'],
    highlights: [
      'Seamless BLE device pairing',
      'Live biometric telemetry',
      'Cloud-to-device OTA firmware updates',
      'Remote device configuration',
    ],
    imageUrl: 'assets/images/coer.png',
  ),
  Project(
    title: 'Jalam App',
    category: 'Agriculture & IoT Sensor Monitoring Application',
    role: 'Software Engineer',
    client: 'Visense Tech',
    description:
        'An agricultural IoT monitoring application to pair field sensors using BLE, and visualise real-time and historical sensor telemetry.',
    detailedDescription:
        'An agricultural application that lets map farms, partition land into granular monitoring zones, and assign multiple environmental and soil sensors to each sub-area. The app connects field sensors directly or via BLE hubs. Real-time telemetry is streamed over Bluetooth Low Energy, while historical readings are fetched via REST APIs and rendered in interactive time-series charts and structured data tables.',
    tools: ['Flutter', 'Dart', 'Provider', 'REST API', 'SQLite', 'fl_chart', 'BLE', 'Copilot'],
    highlights: [
      'Farm and sub-zone management',
      'Multi-sensor deployments.',
      'Real-time telemetry using BLE',
      'Graphs and tabular data views'
    ],
    imageUrl: 'assets/images/vysense.png',
  ),
  Project(
    title: 'Nudl App',
    category: 'Social Networking & Proximity Dating',
    role: 'Software Engineer',
    client: 'Nudl',
    description:
        'A BLE proximity dating application that discovers nearby compatible users through local preference matching.',
    detailedDescription:
        'A peer-to-peer proximity dating application powered by Bluetooth Low Energy (BLE) advertising and scanning. User dating preferences are stored locally on the device, allowing privacy-focused discovery without relying on continuous GPS tracking. Users can flexibly toggle between BLE advertiser mode, scanner/listener mode, or simultaneous dual mode, receiving instant local push notifications whenever a compatible profile is detected nearby.',
    tools: [
      'Flutter',
      'Dart',
      'Provider',
      'Local Notification',
      'BLE',
      'Shared Preferences',
      'Background Services',
      'Co-Pilet'
    ],
    highlights: [
      'BLE advertising and scanning modes',
      'Peer-to-peer proximity discovery',
      'On-device compatibility matching',
      'Local notifications for nearby match'
    ],
    imageUrl: 'assets/images/nudl.png',
  ),
  Project(
    title: 'Curlys App',
    category: 'IoT & Hardware Control / Automation',
    role: 'Software Engineer',
    client: 'Curlys Enterprise',
    description: 'A subscription-tiered IoT companion application',
    detailedDescription:
        'A cross-platform mobile companion application for real-time hardware bot management and telemetry monitoring. Users scan for nearby hardware units and establish persistent BLE connections to unlock device controls dynamically gated by active subscription tiers. Once paired, the interface streams live sensor readings, visualizes hardware health through on-demand system diagnostics, and executes Over-The-Air (OTA) firmware upgrades. Integrated live GPS location tracking alongside low-latency directional remote-control interfaces for precise field operation.',
    tools: ['Flutter', 'Dart', 'Provider', 'BLE', 'Protobuf', 'Copilot'],
    highlights: [
      'BLE device management',
      'Live sensor telemetry',
      'Live remote control commands',
      'System diagnostics',
    ],
    imageUrl: 'assets/images/curlys.png',
  ),
  Project(
    title: 'Zero Km',
    category: 'E-Commerce & Retail Marketplace',
    role: 'Software Engineer',
    client: 'Zero KM India',
    description: 'Mobile marketplace connecting local sellers and merchants directly with customers.',
    detailedDescription:
        'A cross-platform e-commerce application designed to bring local vendors and independent sellers online. Sellers can list products across multiple categories, making newly added inventory immediately discoverable and purchasable by buyers. The consumer experience features dynamic time-limited promotional deals, wishlists/favorites, persistent shopping cart management, verified buyer ratings, and streamlined end-to-end order checkout.',
    tools: ['Flutter', 'Dart', 'Bloc', 'REST API'],
    highlights: [
      'Time-limited promotional deals',
      'Favorites and persistent shopping cart',
      'Customer ratings and product reviews',
      'End-to-end order checkout'
    ],
    imageUrl: 'assets/images/zeroKm.png',
  ),
  Project(
    title: 'Public Service',
    category: 'Education / Recruitment',
    role: 'Software Engineer',
    client: 'Iverni Ventures',
    description:
        'A recruitment and management platform connecting educators with hiring committees for teaching vacancies',
    detailedDescription:
        'A cross-platform recruitment and workforce management solution tailored for the education sector. The application supports distinct onboarding and registration flows for individual teachers and educational hiring committees. Organizations can post substitute or permanent teaching vacancies, search and filter verified educator profiles, review qualifications, and initiate connection requests. Once a teacher accepts a chat request, an integrated real-time messaging channel unlocks to coordinate interviews and onboarding.',
    tools: ['Flutter', 'Dart', 'Provider', 'Firebase', 'FCM'],
    highlights: [
      'Dual-role authentication and onboarding workflows',
      'Vacancy discovery and candidate search',
      'Consent-driven communication',
      'Push notifications',
    ],
    imageUrl: 'assets/images/public.png',
    androidLink: 'https://play.google.com/store/apps/details?id=com.iverni.publicservices',
  ),
  Project(
    title: 'I Gold',
    category: 'Finance Application',
    role: 'Flutter Developer',
    client: 'Ponnus Online',
    description: 'An application providing real-time currency, bullion, and commodity rates.',
    detailedDescription:
        'A live bullion and financial rates tracking application built with Flutter and Provider, delivering up-to-date currency exchange, gold/bullion pricing, and commodity market figures.',
    tools: ['Flutter', 'Dart', 'Provider', 'REST API'],
    highlights: [
      'Live Bullion Rates',
      'Currency Tracking',
      'Commodity Updates',
    ],
    imageUrl: 'assets/images/iGold.png',
    // images: [
    //   'assets/images/igold.jpeg',
    //   'assets/images/igold.jpeg',
    //   'assets/images/igold.jpeg',
    // ],
  ),
  Project(
    title: 'Hipay Payment Solutions',
    category: 'Recharge Application',
    role: 'Flutter Developer',
    client: 'Hipay Payment Solutions',
    description: 'A recharge application for Indian and international mobile, D2H, and card recharge.',
    detailedDescription:
        'A cross-platform recharge and payment solution built with Flutter, supporting domestic and international mobile top-ups, D2H recharges, and card recharge workflows with real-time notifications.',
    tools: ['Flutter', 'Dart', 'Provider', 'FCM', 'REST API'],
    highlights: [
      'Mobile & D2H Recharge',
      'International Top-up',
      'FCM Notifications',
    ],
    imageUrl: 'assets/images/Hypay_banner.png',
    // images: [
    //   'assets/images/public_service.jpeg',
    //   'assets/images/hipay.jpeg',
    //   'assets/images/public_service.jpeg',
    // ],
    // androidLink: 'https://play.google.com/store/apps/details?id=ae.hipay',
    // iosLink: 'https://apps.apple.com/in/app/hipay-payment-services/id6498886922',
  ),
];

List<Map> contact = [
  {
    "id": "email",
    "logo": const Icon(
      Icons.email,
      size: 20,
      color: AppColors.textSecondary,
    ),
    "url": "shameemulhaquep@gmail.com",
  },
  {
    "id": "GitHub",
    "logo": const Image(
      image: AssetImage('assets/images/github.png'),
      color: AppColors.textSecondary,
    ),
    "url": "https://github.com/S-Haq-ue",
  },
  {
    "id": "Instagram",
    "logo": const Image(image: AssetImage('assets/images/instagram.png')),
    "url": "https://www.instagram.com/s__haq_ue",
  },
  {
    "id": "LinkedIn",
    "logo": const Image(image: AssetImage('assets/images/linkedin.png')),
    "url": "https://www.linkedin.com/in/haque007",
  },
  {
    "id": "Whatsapp",
    "logo": const Icon(
      Bootstrap.whatsapp,
      size: 20,
      color: Colors.green,
    ),
    "url": "9061444173",
  },
];
