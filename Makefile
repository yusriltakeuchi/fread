.PHONY: help setup get gen gen-watch l10n devices run run-dev run-staging run-prod run-android run-ios analyze format test test-cov test-parser build-android apk-prod apk-universal build-ios ipa-prod ipa-appstore clean

DEVICE_FLAG := $(if $(DEVICE),-d $(DEVICE),)

# Computes `(--flavor <env>) (-d <id>)` for flutter run so Android uses flavors
# while iOS/macOS omit --flavor (matching Runner.xcscheme).
define detect_run_flags
$$(DEVICE="$(DEVICE)" python3 -c "import json,os,subprocess,sys; devs=json.loads(subprocess.check_output(['flutter','devices','--machine'],text=True)); req=os.environ.get('DEVICE','').strip(); m=[d for d in devs if d['id']==req or d['id'].startswith(req) or req.lower() in d['name'].lower()] if req else []; mobile=[d for d in devs if d.get('targetPlatform','').startswith(('android','ios'))]; andr=[d for d in mobile if d['targetPlatform'].startswith('android')]; ios=[d for d in mobile if d['targetPlatform'].startswith('ios')]; sys.exit(2) if (not req and andr and ios) else None; t=(m[0] if m else None) if req else ((andr or ios or devs[:1])[0] if (andr or ios or devs) else None); flag=('--flavor '+sys.argv[1]) if (t and t.get('targetPlatform','').startswith('android')) else ''; dev=('-d '+t['id']) if (req and t) else (('-d '+req) if req else ''); print((flag+' '+dev).strip())" $(1))
endef

help:
	@echo "Available targets:"
	@echo "  make setup         - Install deps, generate l10n & Freezed/AutoRoute code"
	@echo "  make run           - Alias for run-dev"
	@echo "  make run-dev       - Run dev entrypoint (auto-detects Android flavor vs iOS)"
	@echo "  make run-staging   - Run staging entrypoint"
	@echo "  make run-prod      - Run prod entrypoint in release mode"
	@echo "  make run-android   - Run dev flavor explicitly on Android"
	@echo "  make run-ios       - Run dev entrypoint explicitly on iOS"
	@echo "  make devices       - List connected devices/emulators"
	@echo "  make analyze       - Run flutter analyze"
	@echo "  make test          - Run all tests"
	@echo "  make test-cov      - Run all tests with coverage"
	@echo "  make apk-prod      - Build split release APKs for prod flavor"
	@echo "  make apk-universal - Build universal release APK for prod flavor"
	@echo "  make ipa-prod      - Build ad-hoc release IPA for direct iOS install"
	@echo "  make ipa-appstore  - Build App Store Connect release IPA"
	@echo ""
	@echo "Optional: DEVICE=<id> ARGS='--dart-define=MIRROR_BASE_URL=...' make run-dev"

setup: get gen

get:
	flutter pub get

l10n:
	flutter gen-l10n

gen:
	flutter gen-l10n && dart run build_runner build --delete-conflicting-outputs

gen-watch:
	dart run build_runner watch --delete-conflicting-outputs

devices:
	flutter devices

run: run-dev

run-dev:
	@FLAGS=$(call detect_run_flags,dev); \
	if [ $$? -eq 2 ]; then echo "Multiple Android & iOS devices found. Use: make run-android, make run-ios, or make run-dev DEVICE=<id>"; exit 1; fi; \
	echo "flutter run $$FLAGS -t lib/main_dev.dart --dart-define=APP_ENV=dev --dart-define=VERBOSE_LOGS=true $(ARGS)"; \
	flutter run $$FLAGS -t lib/main_dev.dart --dart-define=APP_ENV=dev --dart-define=VERBOSE_LOGS=true $(ARGS)

run-staging:
	@FLAGS=$(call detect_run_flags,staging); \
	if [ $$? -eq 2 ]; then echo "Multiple Android & iOS devices found. Use: make run-android, make run-ios, or make run-staging DEVICE=<id>"; exit 1; fi; \
	echo "flutter run $$FLAGS -t lib/main_staging.dart --dart-define=APP_ENV=staging $(ARGS)"; \
	flutter run $$FLAGS -t lib/main_staging.dart --dart-define=APP_ENV=staging $(ARGS)

run-prod:
	@FLAGS=$(call detect_run_flags,prod); \
	if [ $$? -eq 2 ]; then echo "Multiple Android & iOS devices found. Use: make run-android, make run-ios, or make run-prod DEVICE=<id>"; exit 1; fi; \
	echo "flutter run $$FLAGS -t lib/main_prod.dart --dart-define=APP_ENV=prod --release $(ARGS)"; \
	flutter run $$FLAGS -t lib/main_prod.dart --dart-define=APP_ENV=prod --release $(ARGS)

run-android:
	flutter run --flavor dev -t lib/main_dev.dart --dart-define=APP_ENV=dev --dart-define=VERBOSE_LOGS=true $(DEVICE_FLAG) $(ARGS)

run-ios:
	flutter run -t lib/main_dev.dart --dart-define=APP_ENV=dev --dart-define=VERBOSE_LOGS=true $(DEVICE_FLAG) $(ARGS)

analyze:
	flutter analyze

format:
	dart format lib test

test:
	NO_PROXY="127.0.0.1,localhost" no_proxy="127.0.0.1,localhost" flutter test

test-cov:
	NO_PROXY="127.0.0.1,localhost" no_proxy="127.0.0.1,localhost" flutter test --coverage

test-parser:
	NO_PROXY="127.0.0.1,localhost" no_proxy="127.0.0.1,localhost" flutter test test/parsing

build-android: apk-prod

apk-prod:
	flutter build apk --release --flavor prod -t lib/main_prod.dart --split-per-abi

apk-universal:
	flutter build apk --release --flavor prod -t lib/main_prod.dart

build-ios: ipa-prod

ipa-prod:
	flutter build ipa --release --export-method ad-hoc -t lib/main_prod.dart --dart-define=APP_ENV=prod

ipa-appstore:
	flutter build ipa --release --export-method app-store -t lib/main_prod.dart --dart-define=APP_ENV=prod

clean:
	flutter clean && flutter pub get
