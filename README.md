# ExpoModulesProvider is missing `@ExpoModule` classes for a project under /tmp or /var

Blank app from `npx create-expo-app@latest --template blank@next` (Expo SDK 59), plus `expo-application` and `expo-haptics`.

## Reproduce (macOS)

```sh
cd /tmp
git clone https://github.com/edvinerikson/expo-modules-provider-repro.git
cd expo-modules-provider-repro
npm install
./repro.sh
```

`repro.sh` runs `expo-modules-autolinking generate-modules-provider` for iOS and lists the module classes in the generated file.

Under `/tmp`:

```
EXConstants::ConstantsModule.self
Expo::ExpoFetchModule.self
ExpoAsset::AssetModule.self
```

Under the home directory:

```
EXConstants::ConstantsModule.self
Expo::ExpoFetchModule.self
ExpoApplication::ApplicationModule.self
ExpoAsset::AssetModule.self
ExpoHaptics::HapticsModule.self
```

`ApplicationModule` and `HapticsModule` are declared with `@ExpoModule` and are dropped when the project path is a symlinked one (`/tmp` → `/private/tmp`, `/var` → `/private/var`).
