package com.mahaan.tokensupport.premium;

import android.content.Context;
import android.content.SharedPreferences;
import java.security.MessageDigest;
import java.util.Locale;

/**
 * Offline premium license key engine.
 *
 * Keys are validated by SHA-256 digest so no plain key is stored inside the APK.
 * Accepted format: MAHAAN-XXXX-XXXX-XXXX (dashes/spaces/case are ignored).
 */
public final class LicenseManager {
    private static final String REALM = "MahaanPremiumKeyRealm";

    /** SHA-256(compact_key + "|" + REALM) for all valid premium keys. */
    private static final String[] VALID_HASHES = new String[] {
            "0bed559081be10b423b2b7808b6e623b9001f072faf63c5faf77e6a9c2bd1700", // owner key
            "b1a4d583c1b22918489a8751d2d28d2605b3d78617d64fb8fe31e8b01f54c28a",
            "be9a3b97678738a031dbc270d84eec5eb40ed2ef985d0340e784595c9094c7d6",
            "182977e4cfe176eb08329e3f9c4e38f2a5986b1758192e8557abb3da9cc8f267"
    };

    public static final String KEY_UNLOCKED = "premium_unlocked";
    public static final String KEY_ACTIVATED_KEY = "premium_key_masked";
    public static final String KEY_UNLOCKED_AT = "premium_unlocked_at";

    private static volatile Context appContext;
    private static volatile boolean activeCache = false;

    private LicenseManager() {
    }

    private static SharedPreferences prefs(Context ctx) {
        rememberContext(ctx);
        return LanguageManager.prefs(ctx);
    }

    public static void rememberContext(Context ctx) {
        if (ctx != null) {
            Context app = ctx.getApplicationContext();
            appContext = app != null ? app : ctx;
        }
    }

    private static boolean readUnlocked(Context ctx) {
        SharedPreferences sp = prefs(ctx);
        return sp.getBoolean(KEY_UNLOCKED, false)
                && !sp.getString(KEY_ACTIVATED_KEY, "").isEmpty();
    }

    public static boolean isUnlocked(Context ctx) {
        if (ctx == null) {
            return isPremiumActive();
        }
        try {
            boolean unlocked = readUnlocked(ctx);
            activeCache = unlocked;
            return unlocked;
        } catch (Throwable t) {
            activeCache = false;
            return false;
        }
    }

    /**
     * No-context, thread-safe check used by the DEX patcher so premium modules
     * (Dialogue Killer + Protection Compatibility) are injected automatically
     * into every clone patch whenever a valid key is active.
     */
    public static boolean isPremiumActive() {
        Context ctx = appContext;
        if (ctx == null) {
            return activeCache;
        }
        try {
            boolean unlocked = readUnlocked(ctx);
            activeCache = unlocked;
            return unlocked;
        } catch (Throwable t) {
            return activeCache;
        }
    }

    public static String getMaskedKey(Context ctx) {
        if (ctx == null) {
            return "";
        }
        try {
            return prefs(ctx).getString(KEY_ACTIVATED_KEY, "");
        } catch (Throwable t) {
            return "";
        }
    }

    public static long getUnlockedAt(Context ctx) {
        if (ctx == null) {
            return 0L;
        }
        try {
            return prefs(ctx).getLong(KEY_UNLOCKED_AT, 0L);
        } catch (Throwable t) {
            return 0L;
        }
    }

    /** Canonical key: uppercase, no spaces or dashes. */
    public static String compact(String raw) {
        if (raw == null) {
            return "";
        }
        return raw.trim().toUpperCase(Locale.US).replace("-", "").replace(" ", "").replace("_", "");
    }

    public static String mask(String raw) {
        String k = compact(raw);
        String tail = k.length() <= 4 ? "••••" : k.substring(k.length() - 4);
        return "MAHAAN-••••-••••-" + tail;
    }

    public static boolean isValidKey(String raw) {
        String k = compact(raw);
        if (k.length() < 12) {
            return false;
        }
        try {
            MessageDigest md = MessageDigest.getInstance("SHA-256");
            byte[] dig = md.digest((k + "|" + REALM).getBytes("UTF-8"));
            StringBuilder sb = new StringBuilder(dig.length * 2);
            for (int i = 0; i < dig.length; i++) {
                int v = dig[i] & 0xFF;
                if (v < 16) {
                    sb.append('0');
                }
                sb.append(Integer.toHexString(v));
            }
            String hash = sb.toString();
            for (int i = 0; i < VALID_HASHES.length; i++) {
                if (VALID_HASHES[i].equals(hash)) {
                    return true;
                }
            }
        } catch (Throwable ignored) {
        }
        return false;
    }

    /** Returns true and persists the unlocked state when the key is valid. */
    public static boolean unlock(Context ctx, String raw) {
        if (ctx == null || !isValidKey(raw)) {
            return false;
        }
        String mask = mask(raw);
        prefs(ctx).edit()
                .putBoolean(KEY_UNLOCKED, true)
                .putString(KEY_ACTIVATED_KEY, mask)
                .putLong(KEY_UNLOCKED_AT, System.currentTimeMillis())
                .apply();
        activeCache = true;
        return true;
    }

    public static void lock(Context ctx) {
        if (ctx == null) {
            return;
        }
        prefs(ctx).edit()
                .putBoolean(KEY_UNLOCKED, false)
                .putString(KEY_ACTIVATED_KEY, "")
                .putLong(KEY_UNLOCKED_AT, 0L)
                .apply();
        activeCache = false;
    }
}
