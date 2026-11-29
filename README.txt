AFSHAR ENTERPRISES — APP + WEBSITE STARTER
==========================================

Included
- Existing responsive English storefront and local demo admin (index.html)
- PWA manifest + service worker (installable from a supported browser after HTTPS hosting)
- Capacitor configuration starter for a future Android APK build
- Supabase database schema starter (supabase_schema.sql)

IMPORTANT CURRENT STATUS
This package is NOT a live production store and does NOT contain a signed APK.
The current index.html demo stores products, staff and orders in the visitor's browser localStorage.
That means data is NOT shared between customers/devices and orders are NOT delivered to a central admin.
Do not accept real customer orders or payments using this demo as if it were production-ready.

WHAT IS STILL REQUIRED FOR A REAL LAUNCH
1. Create/authorize a hosting account and publish the website over HTTPS.
2. Create a Supabase project; configure authentication, secure Row Level Security policies,
   image storage, order creation, inventory validation and admin/staff roles.
3. Integrate the frontend with that backend and test multi-device customer/admin flows.
4. Connect and verify the business domain DNS.
5. Build and sign the Android APK using Android Studio/Capacitor, then test installation.
6. Add a payment gateway only after the business account/KYC and credentials are ready.

ANDROID PWA INSTALL
Once deployed over HTTPS, open the website in Chrome on Android and use the browser menu
-> Install app / Add to Home screen. This creates an installable web app, not a native APK.

ANDROID APK BUILD (after backend integration)
- Install Node.js and Android Studio on a computer.
- In the project folder: npm init -y
- Install Capacitor: npm install @capacitor/core @capacitor/cli @capacitor/android
- Run: npx cap add android
- Run: npx cap sync android
- Run: npx cap open android
- In Android Studio, configure signing and build a release APK.

BUSINESS DETAILS PRE-FILLED
AFSHAR ENTERPRISES
Gormi, Mehgaon Road, Bhind, Madhya Pradesh 477660, India
WhatsApp: +91 83778 54404
Language: English
Order channels intended: website checkout + WhatsApp
Admin model intended: owner + limited staff accounts

Never share hosting/database passwords, OTPs, secret API keys or payment credentials in chat.
Use the provider's secure dashboard. A production backend integration requires project URL/public
key for client setup and server-side secrets kept only in secure server environment variables.
