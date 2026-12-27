.class Lcom/android/tools/smali/dexlib2/analysis/ClassProto$9;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/util/function/Supplier;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/tools/smali/dexlib2/analysis/ClassProto;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/function/Supplier<",
        "Ljava/util/List<",
        "Lcom/android/tools/smali/dexlib2/iface/Method;",
        ">;>;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/tools/smali/dexlib2/analysis/ClassProto;


# direct methods
.method public constructor <init>(Lcom/android/tools/smali/dexlib2/analysis/ClassProto;)V
    .locals 0

    .line 1092
    iput-object p1, p0, Lcom/android/tools/smali/dexlib2/analysis/ClassProto$9;->this$0:Lcom/android/tools/smali/dexlib2/analysis/ClassProto;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic get()Ljava/lang/Object;
    .locals 0

    .line 1092
    invoke-virtual {p0}, Lcom/android/tools/smali/dexlib2/analysis/ClassProto$9;->get()Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public get()Ljava/util/List;
    .locals 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/android/tools/smali/dexlib2/iface/Method;",
            ">;"
        }
    .end annotation

    .line 1094
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x0

    .line 1099
    :try_start_0
    iget-object v2, p0, Lcom/android/tools/smali/dexlib2/analysis/ClassProto$9;->this$0:Lcom/android/tools/smali/dexlib2/analysis/ClassProto;

    invoke-virtual {v2}, Lcom/android/tools/smali/dexlib2/analysis/ClassProto;->getSuperclass()Ljava/lang/String;

    move-result-object v2
    :try_end_0
    .catch Lcom/android/tools/smali/dexlib2/analysis/UnresolvedClassException; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz v2, :cond_0

    .line 1107
    iget-object v3, p0, Lcom/android/tools/smali/dexlib2/analysis/ClassProto$9;->this$0:Lcom/android/tools/smali/dexlib2/analysis/ClassProto;

    iget-object v3, v3, Lcom/android/tools/smali/dexlib2/analysis/ClassProto;->classPath:Lcom/android/tools/smali/dexlib2/analysis/ClassPath;

    invoke-virtual {v3, v2}, Lcom/android/tools/smali/dexlib2/analysis/ClassPath;->getClass(Ljava/lang/CharSequence;)Lcom/android/tools/smali/dexlib2/analysis/TypeProto;

    move-result-object v2

    check-cast v2, Lcom/android/tools/smali/dexlib2/analysis/ClassProto;

    .line 1108
    invoke-virtual {v2}, Lcom/android/tools/smali/dexlib2/analysis/ClassProto;->getVtable()Ljava/util/List;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 1112
    iget-boolean v2, v2, Lcom/android/tools/smali/dexlib2/analysis/ClassProto;->vtableFullyResolved:Z

    if-nez v2, :cond_0

    .line 1113
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/analysis/ClassProto$9;->this$0:Lcom/android/tools/smali/dexlib2/analysis/ClassProto;

    iput-boolean v1, p0, Lcom/android/tools/smali/dexlib2/analysis/ClassProto;->vtableFullyResolved:Z

    return-object v0

    .line 1120
    :cond_0
    iget-object v2, p0, Lcom/android/tools/smali/dexlib2/analysis/ClassProto$9;->this$0:Lcom/android/tools/smali/dexlib2/analysis/ClassProto;

    invoke-virtual {v2}, Lcom/android/tools/smali/dexlib2/analysis/ClassProto;->isInterface()Z

    move-result v2

    if-nez v2, :cond_9

    .line 1121
    iget-object v2, p0, Lcom/android/tools/smali/dexlib2/analysis/ClassProto$9;->this$0:Lcom/android/tools/smali/dexlib2/analysis/ClassProto;

    invoke-virtual {v2}, Lcom/android/tools/smali/dexlib2/analysis/ClassProto;->getClassDef()Lcom/android/tools/smali/dexlib2/iface/ClassDef;

    move-result-object v3

    invoke-interface {v3}, Lcom/android/tools/smali/dexlib2/iface/ClassDef;->getVirtualMethods()Ljava/lang/Iterable;

    move-result-object v3

    const/4 v4, 0x1

    invoke-static {v2, v3, v0, v4, v4}, Lcom/android/tools/smali/dexlib2/analysis/ClassProto;->access$500(Lcom/android/tools/smali/dexlib2/analysis/ClassProto;Ljava/lang/Iterable;Ljava/util/List;ZZ)V

    .line 1123
    iget-object v2, p0, Lcom/android/tools/smali/dexlib2/analysis/ClassProto$9;->this$0:Lcom/android/tools/smali/dexlib2/analysis/ClassProto;

    invoke-virtual {v2}, Lcom/android/tools/smali/dexlib2/analysis/ClassProto;->getDirectInterfaces()Ljava/lang/Iterable;

    move-result-object v2

    invoke-static {v2}, Lcom/android/tools/smali/util/Hex;->toList(Ljava/lang/Iterable;)Ljava/util/ArrayList;

    move-result-object v2

    .line 1124
    invoke-static {v2}, Ljava/util/Collections;->reverse(Ljava/util/List;)V

    .line 1126
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 1127
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 1128
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 1130
    new-instance v6, Ljava/util/HashMap;

    invoke-direct {v6}, Ljava/util/HashMap;-><init>()V

    .line 1132
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v7

    move v8, v1

    :cond_1
    if-ge v8, v7, :cond_8

    invoke-virtual {v2, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    add-int/lit8 v8, v8, 0x1

    check-cast v9, Lcom/android/tools/smali/dexlib2/iface/ClassDef;

    .line 1133
    invoke-interface {v9}, Lcom/android/tools/smali/dexlib2/iface/ClassDef;->getVirtualMethods()Ljava/lang/Iterable;

    move-result-object v9

    invoke-interface {v9}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :cond_2
    :goto_0
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_1

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/android/tools/smali/dexlib2/iface/Method;

    .line 1135
    iget-object v11, p0, Lcom/android/tools/smali/dexlib2/analysis/ClassProto$9;->this$0:Lcom/android/tools/smali/dexlib2/analysis/ClassProto;

    invoke-static {v11, v0, v10}, Lcom/android/tools/smali/dexlib2/analysis/ClassProto;->access$900(Lcom/android/tools/smali/dexlib2/analysis/ClassProto;Ljava/util/List;Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;)I

    move-result v11

    .line 1142
    iget-object v12, p0, Lcom/android/tools/smali/dexlib2/analysis/ClassProto$9;->this$0:Lcom/android/tools/smali/dexlib2/analysis/ClassProto;

    if-ltz v11, :cond_3

    .line 1138
    invoke-virtual {v0, v11}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lcom/android/tools/smali/dexlib2/iface/Method;

    invoke-static {v12, v10, v13}, Lcom/android/tools/smali/dexlib2/analysis/ClassProto;->access$700(Lcom/android/tools/smali/dexlib2/analysis/ClassProto;Lcom/android/tools/smali/dexlib2/iface/Method;Lcom/android/tools/smali/dexlib2/iface/Method;)Z

    move-result v12

    if-eqz v12, :cond_2

    .line 1139
    invoke-virtual {v0, v11, v10}, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 1142
    :cond_3
    invoke-static {v12, v3, v10}, Lcom/android/tools/smali/dexlib2/analysis/ClassProto;->access$900(Lcom/android/tools/smali/dexlib2/analysis/ClassProto;Ljava/util/List;Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;)I

    move-result v11

    if-ltz v11, :cond_4

    .line 1145
    sget-object v12, Lcom/android/tools/smali/dexlib2/AccessFlags;->ABSTRACT:Lcom/android/tools/smali/dexlib2/AccessFlags;

    invoke-interface {v10}, Lcom/android/tools/smali/dexlib2/iface/Method;->getAccessFlags()I

    move-result v13

    invoke-virtual {v12, v13}, Lcom/android/tools/smali/dexlib2/AccessFlags;->isSet(I)Z

    move-result v12

    if-nez v12, :cond_2

    .line 1146
    iget-object v12, p0, Lcom/android/tools/smali/dexlib2/analysis/ClassProto$9;->this$0:Lcom/android/tools/smali/dexlib2/analysis/ClassProto;

    iget-object v12, v12, Lcom/android/tools/smali/dexlib2/analysis/ClassProto;->classPath:Lcom/android/tools/smali/dexlib2/analysis/ClassPath;

    .line 1147
    invoke-virtual {v3, v11}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lcom/android/tools/smali/dexlib2/iface/Method;

    invoke-interface {v13}, Lcom/android/tools/smali/dexlib2/iface/Method;->getDefiningClass()Ljava/lang/String;

    move-result-object v13

    .line 1146
    invoke-virtual {v12, v13}, Lcom/android/tools/smali/dexlib2/analysis/ClassPath;->getClass(Ljava/lang/CharSequence;)Lcom/android/tools/smali/dexlib2/analysis/TypeProto;

    move-result-object v12

    check-cast v12, Lcom/android/tools/smali/dexlib2/analysis/ClassProto;

    .line 1148
    invoke-interface {v10}, Lcom/android/tools/smali/dexlib2/iface/Method;->getDefiningClass()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v12, v10}, Lcom/android/tools/smali/dexlib2/analysis/ClassProto;->implementsInterface(Ljava/lang/String;)Z

    move-result v10

    if-nez v10, :cond_2

    .line 1149
    invoke-virtual {v3, v11}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/android/tools/smali/dexlib2/iface/Method;

    .line 1150
    invoke-virtual {v4, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 1156
    :cond_4
    iget-object v11, p0, Lcom/android/tools/smali/dexlib2/analysis/ClassProto$9;->this$0:Lcom/android/tools/smali/dexlib2/analysis/ClassProto;

    invoke-static {v11, v4, v10}, Lcom/android/tools/smali/dexlib2/analysis/ClassProto;->access$900(Lcom/android/tools/smali/dexlib2/analysis/ClassProto;Ljava/util/List;Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;)I

    move-result v11

    if-ltz v11, :cond_5

    goto :goto_0

    .line 1164
    :cond_5
    iget-object v11, p0, Lcom/android/tools/smali/dexlib2/analysis/ClassProto$9;->this$0:Lcom/android/tools/smali/dexlib2/analysis/ClassProto;

    invoke-static {v11, v5, v10}, Lcom/android/tools/smali/dexlib2/analysis/ClassProto;->access$900(Lcom/android/tools/smali/dexlib2/analysis/ClassProto;Ljava/util/List;Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;)I

    move-result v11

    if-ltz v11, :cond_6

    .line 1167
    sget-object v12, Lcom/android/tools/smali/dexlib2/AccessFlags;->ABSTRACT:Lcom/android/tools/smali/dexlib2/AccessFlags;

    invoke-interface {v10}, Lcom/android/tools/smali/dexlib2/iface/Method;->getAccessFlags()I

    move-result v13

    invoke-virtual {v12, v13}, Lcom/android/tools/smali/dexlib2/AccessFlags;->isSet(I)Z

    move-result v12

    if-nez v12, :cond_2

    .line 1169
    iget-object v12, p0, Lcom/android/tools/smali/dexlib2/analysis/ClassProto$9;->this$0:Lcom/android/tools/smali/dexlib2/analysis/ClassProto;

    iget-object v12, v12, Lcom/android/tools/smali/dexlib2/analysis/ClassProto;->classPath:Lcom/android/tools/smali/dexlib2/analysis/ClassPath;

    .line 1170
    invoke-virtual {v5, v11}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lcom/android/tools/smali/dexlib2/iface/Method;

    invoke-interface {v13}, Lcom/android/tools/smali/dexlib2/iface/Method;->getDefiningClass()Ljava/lang/String;

    move-result-object v13

    .line 1169
    invoke-virtual {v12, v13}, Lcom/android/tools/smali/dexlib2/analysis/ClassPath;->getClass(Ljava/lang/CharSequence;)Lcom/android/tools/smali/dexlib2/analysis/TypeProto;

    move-result-object v12

    check-cast v12, Lcom/android/tools/smali/dexlib2/analysis/ClassProto;

    .line 1171
    invoke-interface {v10}, Lcom/android/tools/smali/dexlib2/iface/Method;->getDefiningClass()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v12, v13}, Lcom/android/tools/smali/dexlib2/analysis/ClassProto;->implementsInterface(Ljava/lang/String;)Z

    move-result v12

    if-nez v12, :cond_2

    .line 1172
    invoke-virtual {v5, v11}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lcom/android/tools/smali/dexlib2/iface/Method;

    .line 1173
    invoke-virtual {v6, v11}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/Integer;

    invoke-virtual {v11}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1174
    invoke-virtual {v6, v10, v11}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1175
    invoke-virtual {v3, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_0

    .line 1181
    :cond_6
    sget-object v11, Lcom/android/tools/smali/dexlib2/AccessFlags;->ABSTRACT:Lcom/android/tools/smali/dexlib2/AccessFlags;

    invoke-interface {v10}, Lcom/android/tools/smali/dexlib2/iface/Method;->getAccessFlags()I

    move-result v12

    invoke-virtual {v11, v12}, Lcom/android/tools/smali/dexlib2/AccessFlags;->isSet(I)Z

    move-result v11

    if-nez v11, :cond_7

    .line 1182
    invoke-virtual {v3, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1183
    invoke-virtual {v6}, Ljava/util/HashMap;->size()I

    move-result v11

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-virtual {v6, v10, v11}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_0

    .line 1185
    :cond_7
    invoke-virtual {v5, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1186
    invoke-virtual {v6}, Ljava/util/HashMap;->size()I

    move-result v11

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-virtual {v6, v10, v11}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_0

    .line 1192
    :cond_8
    new-instance v2, Lcom/android/tools/smali/dexlib2/analysis/ClassProto$9$1;

    invoke-direct {v2, p0, v6}, Lcom/android/tools/smali/dexlib2/analysis/ClassProto$9$1;-><init>(Lcom/android/tools/smali/dexlib2/analysis/ClassProto$9;Ljava/util/HashMap;)V

    .line 1201
    invoke-static {v3, v2}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 1202
    invoke-static {v4, v2}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 1203
    invoke-static {v5, v2}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 1204
    iget-object v2, p0, Lcom/android/tools/smali/dexlib2/analysis/ClassProto$9;->this$0:Lcom/android/tools/smali/dexlib2/analysis/ClassProto;

    invoke-static {v2, v3, v0, v1, v1}, Lcom/android/tools/smali/dexlib2/analysis/ClassProto;->access$500(Lcom/android/tools/smali/dexlib2/analysis/ClassProto;Ljava/lang/Iterable;Ljava/util/List;ZZ)V

    .line 1205
    iget-object v2, p0, Lcom/android/tools/smali/dexlib2/analysis/ClassProto$9;->this$0:Lcom/android/tools/smali/dexlib2/analysis/ClassProto;

    invoke-static {v2, v4, v0, v1, v1}, Lcom/android/tools/smali/dexlib2/analysis/ClassProto;->access$500(Lcom/android/tools/smali/dexlib2/analysis/ClassProto;Ljava/lang/Iterable;Ljava/util/List;ZZ)V

    .line 1206
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/analysis/ClassProto$9;->this$0:Lcom/android/tools/smali/dexlib2/analysis/ClassProto;

    invoke-static {p0, v5, v0, v1, v1}, Lcom/android/tools/smali/dexlib2/analysis/ClassProto;->access$500(Lcom/android/tools/smali/dexlib2/analysis/ClassProto;Ljava/lang/Iterable;Ljava/util/List;ZZ)V

    :cond_9
    return-object v0

    .line 1101
    :catch_0
    iget-object v2, p0, Lcom/android/tools/smali/dexlib2/analysis/ClassProto$9;->this$0:Lcom/android/tools/smali/dexlib2/analysis/ClassProto;

    iget-object v2, v2, Lcom/android/tools/smali/dexlib2/analysis/ClassProto;->classPath:Lcom/android/tools/smali/dexlib2/analysis/ClassPath;

    const-string v3, "Ljava/lang/Object;"

    invoke-virtual {v2, v3}, Lcom/android/tools/smali/dexlib2/analysis/ClassPath;->getClass(Ljava/lang/CharSequence;)Lcom/android/tools/smali/dexlib2/analysis/TypeProto;

    move-result-object v2

    check-cast v2, Lcom/android/tools/smali/dexlib2/analysis/ClassProto;

    invoke-virtual {v2}, Lcom/android/tools/smali/dexlib2/analysis/ClassProto;->getVtable()Ljava/util/List;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 1102
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/analysis/ClassProto$9;->this$0:Lcom/android/tools/smali/dexlib2/analysis/ClassProto;

    iput-boolean v1, p0, Lcom/android/tools/smali/dexlib2/analysis/ClassProto;->vtableFullyResolved:Z

    return-object v0
.end method
