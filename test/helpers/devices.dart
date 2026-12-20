import 'package:material_ui/material_ui.dart';

/// A viewport to test on: its name, its logical size and the system UI it
/// leaves out (notch or Dynamic Island, home indicator). Browsers with their
/// toolbars showing leave none.
typedef Device = (String, Size, EdgeInsets);

/// Phones in portrait where no screen may scroll: 360×540 and up, in the app
/// (full screen, with its safe areas) and in the browser with its toolbars.
const supportedPortrait = <Device>[
  ('360×540', Size(360, 540), EdgeInsets.zero),
  ('Android Chrome 360×560', Size(360, 560), EdgeInsets.zero),
  ('iPhone SE Safari 375×553', Size(375, 553), EdgeInsets.zero),
  ('Android Chrome 360×680', Size(360, 680), EdgeInsets.zero),
  ('iPhone 16 Safari 393×659', Size(393, 659), EdgeInsets.zero),
  ('Pixel Chrome 412×780', Size(412, 780), EdgeInsets.zero),
  ('iPhone mini 375×812', Size(375, 812), EdgeInsets.only(top: 50, bottom: 34)),
  ('iPhone 16 393×852', Size(393, 852), EdgeInsets.only(top: 59, bottom: 34)),
  (
    'iPhone 16 Pro Max 440×956',
    Size(440, 956),
    EdgeInsets.only(top: 62, bottom: 34),
  ),
];

/// Phones in landscape where no screen may scroll: 640×320 and up.
const supportedLandscape = <Device>[
  ('640×320', Size(640, 320), EdgeInsets.zero),
  ('720×320', Size(720, 320), EdgeInsets.zero),
  ('800×320', Size(800, 320), EdgeInsets.zero),
  ('iPhone SE 667×375', Size(667, 375), EdgeInsets.zero),
  (
    'iPhone 16 Safari 852×330',
    Size(852, 330),
    EdgeInsets.only(left: 59, right: 59),
  ),
  (
    'iPhone 16 852×393',
    Size(852, 393),
    EdgeInsets.only(left: 59, right: 59, bottom: 21),
  ),
];

/// Tablets, both ways: they already fit and must keep fitting.
const tablets = <Device>[
  ('iPad mini 744×1133', Size(744, 1133), EdgeInsets.only(top: 24, bottom: 20)),
  ('iPad mini 1133×744', Size(1133, 744), EdgeInsets.only(top: 24, bottom: 20)),
  ('iPad 820×1180', Size(820, 1180), EdgeInsets.only(top: 24, bottom: 20)),
  ('iPad 1180×820', Size(1180, 820), EdgeInsets.only(top: 24, bottom: 20)),
];

/// Every viewport of the supported range.
const supportedDevices = [
  ...supportedPortrait,
  ...supportedLandscape,
  ...tablets,
];

/// Smaller than the range: they may scroll, but nothing may overflow.
const belowRange = <Device>[
  ('iPhone SE 1 320×568', Size(320, 568), EdgeInsets.only(top: 20)),
  ('iPhone SE 1 568×320', Size(568, 320), EdgeInsets.zero),
  ('Android Chrome 800×290', Size(800, 290), EdgeInsets.zero),
];
