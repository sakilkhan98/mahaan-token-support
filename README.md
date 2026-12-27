# Gmail Clone Patch -Token Support (Premium)

Premium, key-activated Gmail token toolkit for patched clones — no root, no Shizuku.

- **App name:** `Gmail Clone Patch -Token Support`
- **Package:** `com.mahaan.tokensupport`
- **Premium features:** Dialogue Killer, Protection & Encryption Compatibility, Gmail Token Bridge, Patch Studio, 3 languages (English / Hindi / Bangla), key-based Premium activation and GitHub auto-updates.
- **Credits:** Created by it's SakiL x mahan ‼️
- **Telegram:** https://t.me/Sharechat_ns_098

## Premium key

Premium unlocks after entering a valid key in the app (lock screen or Settings → Premium Plan). Keys are verified offline with SHA-256 hashes, so no plaintext key is stored in the APK. The activation is saved in the shared preferences file `mahaan_premium_prefs` and survives app updates.

## Automatic updates (GitHub Releases → installed app)

```
push to main ──► GitHub Actions (.github/workflows/release.yml)
                   ├─ stamps version  18.0.<run> / versionCode 100+<run>
                   ├─ builds APK with Apktool 2.11.1 (aapt2)
                   ├─ aligns + signs with the release keystore (repo secret)
                   └─ publishes GitHub Release  v18.0.<run>
                                      │
installed app ──► Settings → App Updates (or launch while Premium active)
                   ├─ GET /repos/sakilkhan98/mahaan-token-support/releases/latest
                   ├─ compares release tag with installed versionName
                   └─ downloads APK → PackageInstaller update over the app
```

- Every push to `main` (or a manual **Run workflow** in the Actions tab) creates a **newer signed release**, so installed apps pick it up automatically.
- The release asset is named `mahaan-tokensupport-v<version>.apk`, which the in-app updater (`UpdateManager`) matches.
- Signing uses the same keystore as the installed app, so updates install **in place** and keep the premium key, tokens, patched clones and language setting.
- Required repository secret: `SIGNING_KEYSTORE_B64` (base64 of the PKCS12 keystore, alias `iosglass`, store/key password `android`). `GITHUB_TOKEN` is provided automatically.

### What to change for a new update

Edit the files under `apktool_out/` (smali, resources, assets, manifest) and the Java sources under `src/`. The release job builds directly from `apktool_out/`, so any smali/resource change pushed to `main` is included automatically. `src/` holds the Java sources for the premium classes (`LanguageManager`, `PremiumUi`, `SettingsActivity`, `LicenseManager`, `UpdateManager`) and `DialogKillerPatcher`.

`version.txt` holds the base version (`18.0`). The workflow appends the run number to produce `18.0.1`, `18.0.2`, … and sets `versionCode = 100 + run_number`, so every run is newer than the last.

To start a new major/minor line (e.g. `19.0`), just change `version.txt` and push.

## Local build (Termux / Linux)

```bash
# 1. Compile premium Java sources
javac -encoding UTF-8 -source 8 -target 8 \
  -cp "$ANDROID_JAR:build/stubs" -d build/appclasses src/com/mahaan/tokensupport/premium/*.java

# 2. Dex + disassemble
d8 --min-api 26 --lib "$ANDROID_JAR" --output build/dex $(find build/appclasses -name '*.class')
# baksmali build/dex/classes.dex into build/dex_smali, then copy
# build/dex_smali/com/mahaan/tokensupport/premium/*.smali into
# apktool_out/smali/com/mahaan/tokensupport/premium/

# 3. Remove apktool build cache so version changes apply
rm -rf apktool_out/build

# 4. Build + sign
apktool b apktool_out -o build/unsigned.apk
apksigner sign --ks apktool_out/assets/mahaan_signer.p12 --ks-type PKCS12 \
  --ks-pass pass:android --ks-key-alias iosglass --key-pass pass:android \
  --min-sdk-version 26 --out build/premium.apk build/unsigned.apk
```

## Disclaimer

Gmail Clone Patch -Token Support is an independent third-party toolkit and is not affiliated with, endorsed by, or sponsored by Google, Gmail, ShareChat or any other app mentioned. Users must only use it with accounts and applications they own or are authorised to use. The developers are not responsible for any misuse, account restrictions or damages.
