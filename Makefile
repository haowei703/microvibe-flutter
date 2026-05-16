clean:
	@fvm flutter clean
	@fvm flutter pub get

format:
	@fvm dart format .

lint:
	@fvm flutter analyze

generate:
	@fvm dart run build_runner build --delete-conflicting-outputs

generate-watch:
	@fvm dart run build_runner watch --delete-conflicting-outputs

adb-reverse:
	adb reverse tcp:8080 tcp:8080

%:
	@:
