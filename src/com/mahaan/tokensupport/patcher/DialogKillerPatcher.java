package com.mahaan.tokensupport.patcher;

import com.android.tools.smali.dexlib2.Opcode;
import com.android.tools.smali.dexlib2.Opcodes;
import com.android.tools.smali.dexlib2.base.reference.BaseTypeReference;
import com.android.tools.smali.dexlib2.builder.MutableMethodImplementation;
import com.android.tools.smali.dexlib2.builder.instruction.BuilderInstruction10x;
import com.android.tools.smali.dexlib2.builder.instruction.BuilderInstruction31i;
import com.android.tools.smali.dexlib2.builder.instruction.BuilderInstruction35c;
import com.android.tools.smali.dexlib2.builder.instruction.BuilderInstruction3rc;
import com.android.tools.smali.dexlib2.dexbacked.DexBackedClassDef;
import com.android.tools.smali.dexlib2.dexbacked.DexBackedDexFile;
import com.android.tools.smali.dexlib2.iface.Annotation;
import com.android.tools.smali.dexlib2.iface.ClassDef;
import com.android.tools.smali.dexlib2.iface.DexFile;
import com.android.tools.smali.dexlib2.iface.Field;
import com.android.tools.smali.dexlib2.iface.Method;
import com.android.tools.smali.dexlib2.iface.MethodImplementation;
import com.android.tools.smali.dexlib2.iface.instruction.FiveRegisterInstruction;
import com.android.tools.smali.dexlib2.iface.instruction.Instruction;
import com.android.tools.smali.dexlib2.iface.instruction.OneRegisterInstruction;
import com.android.tools.smali.dexlib2.iface.instruction.ReferenceInstruction;
import com.android.tools.smali.dexlib2.iface.instruction.RegisterRangeInstruction;
import com.android.tools.smali.dexlib2.iface.reference.MethodReference;
import com.android.tools.smali.dexlib2.iface.reference.Reference;
import com.android.tools.smali.dexlib2.immutable.ImmutableMethod;
import com.android.tools.smali.dexlib2.immutable.reference.ImmutableMethodReference;
import com.android.tools.smali.dexlib2.writer.io.MemoryDataStore;
import com.android.tools.smali.dexlib2.writer.pool.DexPool;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;

/**
 * Dialogue Killer.
 *
 * Neutralises blocking dialogs inside patched / cloned APKs at patch time:
 *   - Dialog.show() / AlertDialog.show() / custom Dialog subclasses
 *   - AlertDialog.Builder.show() (framework / AppCompat / Material / subclasses)
 *       -> rewritten to Builder.create(), so a real (hidden) dialog object is
 *          still returned and later calls never throw NullPointerException.
 *   - DialogFragment.show()/showNow() (framework + AndroidX + Material)
 *   - Activity.showDialog(...) calls
 *
 * All rewrites keep the exact instruction size, so branch offsets, try/catch
 * ranges and verifier metadata stay valid.  It works purely in-process on the
 * DEX being patched and needs no extra runtime class inside the target APK.
 */
public final class DialogKillerPatcher {
    private static final String DIALOG = "Landroid/app/Dialog;";
    private static final String ALERT_DIALOG = "Landroid/app/AlertDialog;";
    private static final String ALERT_BUILDER = "Landroid/app/AlertDialog$Builder;";
    private static final String APPCOMPAT_DIALOG = "Landroidx/appcompat/app/AlertDialog;";
    private static final String APPCOMPAT_BUILDER = "Landroidx/appcompat/app/AlertDialog$Builder;";
    private static final String MATERIAL_BUILDER = "Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;";
    private static final String DIALOG_FRAGMENT = "Landroid/app/DialogFragment;";
    private static final String X_DIALOG_FRAGMENT = "Landroidx/fragment/app/DialogFragment;";
    private static final String ACTIVITY = "Landroid/app/Activity;";
    private static final String PROGRESS_DIALOG = "Landroid/app/ProgressDialog;";

    private static final String[] SKIP_PREFIXES = {
        "Landroid/", "Landroidx/", "Lcom/google/", "Lkotlin/", "Lkotlinx/", "Ljava/", "Ljavax/",
        "Lorg/", "Ldalvik/", "Lcom/android/", "Lcom/mahaan/hook/", "Lcom/msmods/hook/",
        "Lcom/mahaan/tokensupport/"
    };

    private DialogKillerPatcher() {
    }

    public static DexPatcherEngine.PatchResult apply(byte[] dexBytes, DexPatcherEngine.DexOptions options, DexPatcherEngine.PatchResult in) {
        if (dexBytes == null || in == null) {
            return in;
        }
        boolean enabled;
        try {
            enabled = options == null || options.dialogKiller || options.protectionBypass;
        } catch (Throwable t) {
            enabled = true;
        }
        if (!enabled) {
            return in;
        }
        try {
            byte[] source = in.dexBytes != null ? in.dexBytes : dexBytes;
            if (!containsDialogMarker(source)) {
                return in;
            }
            DexBackedDexFile dex = new DexBackedDexFile(Opcodes.getDefault(), source);
            Map<String, String> parents = new LinkedHashMap<String, String>();
            // Built-in hierarchy for framework / AndroidX classes (not defined in app dex).
            parents.put("Landroid/app/AlertDialog;", DIALOG);
            parents.put("Landroid/app/ProgressDialog;", ALERT_DIALOG);
            parents.put("Landroid/app/DatePickerDialog;", ALERT_DIALOG);
            parents.put("Landroid/app/TimePickerDialog;", ALERT_DIALOG);
            parents.put("Landroidx/appcompat/app/AppCompatDialog;", DIALOG);
            parents.put("Landroidx/appcompat/app/AlertDialog;", "Landroidx/appcompat/app/AppCompatDialog;");
            parents.put("Lcom/google/android/material/bottomsheet/BottomSheetDialog;", "Landroidx/appcompat/app/AppCompatDialog;");
            parents.put("Landroidx/activity/ComponentDialog;", DIALOG);
            parents.put("Landroidx/appcompat/app/AppCompatDialogFragment;", X_DIALOG_FRAGMENT);
            parents.put("Lcom/google/android/material/bottomsheet/BottomSheetDialogFragment;", X_DIALOG_FRAGMENT);
            parents.put("Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;", APPCOMPAT_BUILDER);
            for (DexBackedClassDef cd : dex.getClasses()) {
                String sup = cd.getSuperclass();
                if (sup != null) {
                    parents.put(cd.getType(), sup);
                }
            }
            int kills = 0;
            LinkedHashSet<ClassDef> outClasses = new LinkedHashSet<ClassDef>();
            for (DexBackedClassDef cd : dex.getClasses()) {
                String type = cd.getType();
                if (isSkipped(type)) {
                    outClasses.add(cd);
                    continue;
                }
                List<Method> newDirect = rewriteGroup(cd.getDirectMethods(), parents);
                List<Method> newVirtual = rewriteGroup(cd.getVirtualMethods(), parents);
                if (newDirect == null && newVirtual == null) {
                    outClasses.add(cd);
                    continue;
                }
                kills += countChanged(cd.getDirectMethods(), newDirect) + countChanged(cd.getVirtualMethods(), newVirtual);
                outClasses.add(new PatchedClassDef(cd,
                        newDirect != null ? newDirect : toList(cd.getDirectMethods()),
                        newVirtual != null ? newVirtual : toList(cd.getVirtualMethods())));
            }
            if (kills <= 0) {
                return in;
            }
            final Opcodes opcodes = dex.getOpcodes();
            final Set<ClassDef> finalClasses = outClasses;
            MemoryDataStore store = new MemoryDataStore(source.length + 131072);
            DexPool.writeTo(store, new DexFile() {
                @Override
                public Set<? extends ClassDef> getClasses() {
                    return finalClasses;
                }

                @Override
                public Opcodes getOpcodes() {
                    return opcodes;
                }
            });
            return new DexPatcherEngine.PatchResult(store.getData(), true, in.tokenHooks, in.otherHooks + kills);
        } catch (Throwable t) {
            return in;
        }
    }

    private static boolean containsDialogMarker(byte[] data) {
        // Fast pre-scan: every killable call references a *Dialog* type
        // (Dialog / AlertDialog / DialogFragment / *Dialog$Builder) or a
        // showDialog method, so a dex without the ASCII bytes "Dialog"
        // cannot contain one. Skipping the full dexlib parse for such
        // files keeps big multi-dex patches fast and safe.
        if (data == null || data.length < 6) {
            return true;
        }
        for (int n = 0; n < data.length - 5; n++) {
            if (data[n] == 'D' && data[n + 1] == 'i' && data[n + 2] == 'a'
                    && data[n + 3] == 'l' && data[n + 4] == 'o' && data[n + 5] == 'g') {
                return true;
            }
        }
        return false;
    }

    private static int countChanged(Iterable<? extends Method> orig, List<Method> rewritten) {
        if (rewritten == null) {
            return 0;
        }
        int n = 0;
        int idx = 0;
        for (Method m : orig) {
            if (idx < rewritten.size() && rewritten.get(idx) != m) {
                n++;
            }
            idx++;
        }
        return n;
    }

    private static boolean isSkipped(String type) {
        if (type == null) {
            return true;
        }
        for (String p : SKIP_PREFIXES) {
            if (type.startsWith(p)) {
                return true;
            }
        }
        return false;
    }

    private static boolean isSubtype(String type, String base, Map<String, String> parents) {
        if (type == null || base == null) {
            return false;
        }
        String cur = type;
        int guard = 0;
        while (cur != null && guard++ < 64) {
            if (cur.equals(base)) {
                return true;
            }
            cur = parents.get(cur);
        }
        return false;
    }

    private static boolean isBuilder(String type, Map<String, String> parents) {
        return isSubtype(type, ALERT_BUILDER, parents) || isSubtype(type, APPCOMPAT_BUILDER, parents);
    }

    private static boolean isBuilderShow(MethodReference ref, Map<String, String> parents) {
        return ref != null && "show".equals(ref.getName()) && ref.getParameterTypes().isEmpty()
                && ref.getDefiningClass() != null && isBuilder(ref.getDefiningClass(), parents);
    }

    private static boolean canSwapToCreate(MethodReference ref, Map<String, String> parents) {
        if (!isBuilderShow(ref, parents)) {
            return false;
        }
        String ret = ref.getReturnType();
        return ALERT_DIALOG.equals(ret) || APPCOMPAT_DIALOG.equals(ret);
    }

    private static int classify(MethodReference ref, Map<String, String> parents) {
        // 0 = not interesting, 1 = void call -> NOP, 2 = value returning -> null/move-result
        String def = ref.getDefiningClass();
        String name = ref.getName();
        List<? extends CharSequence> params = ref.getParameterTypes();
        String ret = ref.getReturnType();
        if (def == null || name == null) {
            return 0;
        }
        if ("show".equals(name) && params.isEmpty()) {
            if ("V".equals(ret) && isSubtype(def, DIALOG, parents)) {
                return 1;
            }
            if (isBuilder(def, parents)) {
                return 2;
            }
        }
        if (("show".equals(name) || "showNow".equals(name))
                && (isSubtype(def, DIALOG_FRAGMENT, parents) || isSubtype(def, X_DIALOG_FRAGMENT, parents))) {
            return "V".equals(ret) ? 1 : 2;
        }
        if ("showDialog".equals(name) && isSubtype(def, ACTIVITY, parents)) {
            return "V".equals(ret) ? 1 : 2;
        }
        return 0;
    }

    private static boolean isInvoke(Opcode op) {
        return op == Opcode.INVOKE_VIRTUAL || op == Opcode.INVOKE_VIRTUAL_RANGE
                || op == Opcode.INVOKE_SUPER || op == Opcode.INVOKE_SUPER_RANGE
                || op == Opcode.INVOKE_DIRECT || op == Opcode.INVOKE_DIRECT_RANGE
                || op == Opcode.INVOKE_STATIC || op == Opcode.INVOKE_STATIC_RANGE;
    }

    private static int countKills(Iterable<? extends Method> methods, Map<String, String> parents) {
        int n = 0;
        for (Method m : methods) {
            MethodImplementation impl = m.getImplementation();
            if (impl == null) {
                continue;
            }
            for (Instruction insn : impl.getInstructions()) {
                if (instructionClass(insn, parents) != 0) {
                    n++;
                }
            }
        }
        return n;
    }

    private static int instructionClass(Instruction insn, Map<String, String> parents) {
        Opcode op = insn.getOpcode();
        if (op == null || !isInvoke(op)) {
            return 0;
        }
        if (!(insn instanceof ReferenceInstruction)) {
            return 0;
        }
        Reference r = ((ReferenceInstruction) insn).getReference();
        if (!(r instanceof MethodReference)) {
            return 0;
        }
        return classify((MethodReference) r, parents);
    }

    private static List<Method> rewriteGroup(Iterable<? extends Method> methods, Map<String, String> parents) {
        List<Method> out = null;
        int idx = 0;
        for (Method m : methods) {
            Method rewritten = rewriteMethod(m, parents);
            if (rewritten != null && out == null) {
                out = new ArrayList<Method>();
                int j = 0;
                for (Method prev : methods) {
                    if (j >= idx) {
                        break;
                    }
                    out.add(prev);
                    j++;
                }
            }
            if (out != null) {
                out.add(rewritten != null ? rewritten : m);
            }
            idx++;
        }
        return out;
    }

    private static Method rewriteMethod(Method method, Map<String, String> parents) {
        MethodImplementation impl = method.getImplementation();
        if (impl == null) {
            return null;
        }
        boolean hasInteresting = false;
        for (Instruction insn : impl.getInstructions()) {
            if (instructionClass(insn, parents) != 0) {
                hasInteresting = true;
                break;
            }
        }
        if (!hasInteresting) {
            return null;
        }
        try {
            MutableMethodImplementation mmi = new MutableMethodImplementation(impl);
            List<com.android.tools.smali.dexlib2.builder.BuilderInstruction> list = mmi.getInstructions();
            boolean changed = false;
            int i = 0;
            while (i < list.size()) {
                Instruction insn = list.get(i);
                int rc = instructionClass(insn, parents);
                if (rc == 0) {
                    i++;
                    continue;
                }
                if (rc == 1) {
                    // invoke (3 code units) -> 3 x nop (same size, keeps all offsets stable)
                    mmi.replaceInstruction(i, new BuilderInstruction10x(Opcode.NOP));
                    mmi.addInstruction(i + 1, new BuilderInstruction10x(Opcode.NOP));
                    mmi.addInstruction(i + 2, new BuilderInstruction10x(Opcode.NOP));
                    i += 3;
                    changed = true;
                    continue;
                }
                MethodReference ref = (MethodReference) ((ReferenceInstruction) insn).getReference();
                if (canSwapToCreate(ref, parents)) {
                    // Builder.show() -> Builder.create(): a real but hidden dialog is returned.
                    ImmutableMethodReference createRef = new ImmutableMethodReference(
                            ref.getDefiningClass(), "create", ref.getParameterTypes(), ref.getReturnType());
                    Opcode op = insn.getOpcode();
                    if (op == Opcode.INVOKE_VIRTUAL || op == Opcode.INVOKE_VIRTUAL_RANGE) {
                        if (insn instanceof FiveRegisterInstruction) {
                            FiveRegisterInstruction f = (FiveRegisterInstruction) insn;
                            mmi.replaceInstruction(i, new BuilderInstruction35c(op, f.getRegisterCount(),
                                    f.getRegisterC(), f.getRegisterD(), f.getRegisterE(), f.getRegisterF(), f.getRegisterG(), createRef));
                        } else if (insn instanceof RegisterRangeInstruction) {
                            RegisterRangeInstruction rr = (RegisterRangeInstruction) insn;
                            mmi.replaceInstruction(i, new BuilderInstruction3rc(op, rr.getStartRegister(), rr.getRegisterCount(), createRef));
                        }
                        i++;
                        changed = true;
                        continue;
                    }
                }
                // Other value-returning call: replace with const/0 on move-result destination.
                int next = i + 1;
                if (next < list.size()) {
                    Opcode nop = list.get(next).getOpcode();
                    if (nop == Opcode.MOVE_RESULT_OBJECT || nop == Opcode.MOVE_RESULT || nop == Opcode.MOVE_RESULT_WIDE) {
                        int dest = ((OneRegisterInstruction) list.get(next)).getRegisterA();
                        if (nop != Opcode.MOVE_RESULT_WIDE) {
                            mmi.replaceInstruction(i, new BuilderInstruction31i(Opcode.CONST, dest, 0));
                            mmi.replaceInstruction(next, new BuilderInstruction10x(Opcode.NOP));
                            i = next + 1;
                            changed = true;
                            continue;
                        }
                    }
                }
                mmi.replaceInstruction(i, new BuilderInstruction10x(Opcode.NOP));
                mmi.addInstruction(i + 1, new BuilderInstruction10x(Opcode.NOP));
                mmi.addInstruction(i + 2, new BuilderInstruction10x(Opcode.NOP));
                i += 3;
                changed = true;
            }
            if (!changed) {
                return null;
            }
            return new ImmutableMethod(method.getDefiningClass(), method.getName(), method.getParameters(),
                    method.getReturnType(), method.getAccessFlags(), method.getAnnotations(),
                    method.getHiddenApiRestrictions(), mmi);
        } catch (Throwable t) {
            return null;
        }
    }

    private static List<Method> toList(Iterable<? extends Method> methods) {
        List<Method> list = new ArrayList<Method>();
        for (Method m : methods) {
            list.add(m);
        }
        return list;
    }

    private static final class PatchedClassDef extends BaseTypeReference implements ClassDef {
        private final ClassDef orig;
        private final List<Method> direct;
        private final List<Method> virtual;

        PatchedClassDef(ClassDef orig, List<Method> direct, List<Method> virtual) {
            this.orig = orig;
            this.direct = direct;
            this.virtual = virtual;
        }

        @Override public int getAccessFlags() { return orig.getAccessFlags(); }
        @Override public Set<? extends Annotation> getAnnotations() { return orig.getAnnotations(); }
        @Override public Iterable<? extends Method> getDirectMethods() { return direct; }
        @Override public Iterable<? extends Field> getFields() { return orig.getFields(); }
        @Override public Iterable<? extends Field> getInstanceFields() { return orig.getInstanceFields(); }
        @Override public List<String> getInterfaces() { return orig.getInterfaces(); }
        @Override public Iterable<? extends Method> getMethods() {
            List<Method> all = new ArrayList<Method>(direct.size() + virtual.size());
            all.addAll(direct);
            all.addAll(virtual);
            return all;
        }
        @Override public String getSourceFile() { return orig.getSourceFile(); }
        @Override public Iterable<? extends Field> getStaticFields() { return orig.getStaticFields(); }
        @Override public String getSuperclass() { return orig.getSuperclass(); }
        @Override public String getType() { return orig.getType(); }
        @Override public Iterable<? extends Method> getVirtualMethods() { return virtual; }
    }
}
