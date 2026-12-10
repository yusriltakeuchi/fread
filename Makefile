.PHONY: get gen gen-watch l10n analyze format test test-parser build-android build-ios clean

get:
	flutter pub get

l10n:
	flutter gen-l10n

gen:
	flutter gen-l10n && dart run build_runner build --delete-conflicting-outputs

gen-watch:
	dart run build_runner watch --delete-conflicting-outputs

analyze:
	flutter analyze

format:
	dart format lib test

test:
	flutter test

test-parser:
	flutter test test/parsing

build-android:
	flutter build apk --release --flavor prod -t lib/main_prod.dart --split-per-abi

build-ios:
	flutter build ios --release --flavor prod -t lib/main_prod.dart

clean:
	flutter clean && flutter pub get
