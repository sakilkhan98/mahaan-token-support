package com.mahaan.tokensupport.service;

import android.app.Activity;
import android.content.Context;
import java.io.File;

public final class PackageInstallHelper {
    public static void onActivityResumed(Activity activity) { }
    public static void onActivityPaused(Activity activity) { }
    public static boolean installApkOrBundle(Context context, File file, String label) { return false; }
}
