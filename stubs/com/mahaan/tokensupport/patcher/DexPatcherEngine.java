package com.mahaan.tokensupport.patcher;

public final class DexPatcherEngine {
    public static final class DexOptions {
        public boolean dialogKiller = true;
        public boolean protectionBypass = true;
        public boolean patchToken = true;
        public boolean spoofAndroidId = false;
        public boolean disableAudioFocus = false;
        public boolean disableFlagSecure = false;
        public boolean disableAds = false;
        public boolean spoofInstaller = false;
        public boolean spoofSignature = false;
        public boolean showPullToast = false;
        public String targetClientId = "";
        public String spoofSeed = "";
        public boolean skipDiscoveryScan = false;
    }
    public static final class PatchResult {
        public final byte[] dexBytes;
        public final boolean modified;
        public final int tokenHooks;
        public final int otherHooks;
        public PatchResult(byte[] b, boolean m, int t, int o) { dexBytes = b; modified = m; tokenHooks = t; otherHooks = o; }
    }
}
