.class public Lcom/example/alzai/MainActivity;
.super Landroidx/appcompat/app/AppCompatActivity;
.source "MainActivity.java"


# static fields
.field private static final REQUEST_IMAGE_CAPTURE:I = 0x1

.field private static final REQUEST_PERMISSION:I = 0x64

.field private static final REQUEST_PICK_IMAGE:I = 0x2

.field private static final UPLOAD_URL:Ljava/lang/String; = "http://192.168.170.6:4000/upload"


# instance fields
.field private etDescription:Landroid/widget/EditText;

.field private etUploaderName:Landroid/widget/EditText;

.field private imageView:Landroid/widget/ImageView;

.field private photoFile:Ljava/io/File;

.field private photoUri:Landroid/net/Uri;


# direct methods
.method static bridge synthetic -$$Nest$mresetFields(Lcom/example/alzai/MainActivity;)V
    .registers 1

    invoke-direct {p0}, Lcom/example/alzai/MainActivity;->resetFields()V

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 33
    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatActivity;-><init>()V

    return-void
.end method

.method private checkPermissions()Z
    .registers 2

    .line 86
    const-string v0, "android.permission.CAMERA"

    invoke-static {p0, v0}, Landroidx/core/content/ContextCompat;->checkSelfPermission(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_12

    .line 87
    const-string v0, "android.permission.READ_EXTERNAL_STORAGE"

    invoke-static {p0, v0}, Landroidx/core/content/ContextCompat;->checkSelfPermission(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_12

    const/4 v0, 0x1

    goto :goto_13

    :cond_12
    const/4 v0, 0x0

    .line 86
    :goto_13
    return v0
.end method

.method private createImageFile(Ljava/lang/String;Ljava/lang/String;)Ljava/io/File;
    .registers 10
    .param p1, "uploaderName"    # Ljava/lang/String;
    .param p2, "description"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 146
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "yyyyMMdd_HHmmss"

    invoke-direct {v0, v1}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    new-instance v1, Ljava/util/Date;

    invoke-direct {v1}, Ljava/util/Date;-><init>()V

    invoke-virtual {v0, v1}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v0

    .line 147
    .local v0, "timeStamp":Ljava/lang/String;
    sget-object v1, Landroid/os/Environment;->DIRECTORY_PICTURES:Ljava/lang/String;

    invoke-virtual {p0, v1}, Lcom/example/alzai/MainActivity;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object v1

    .line 150
    .local v1, "storageDir":Ljava/io/File;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "JPEG_"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, "_"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v4, ".jpg"

    invoke-static {v2, v4, v1}, Ljava/io/File;->createTempFile(Ljava/lang/String;Ljava/lang/String;Ljava/io/File;)Ljava/io/File;

    move-result-object v2

    .line 153
    .local v2, "imageFile":Ljava/io/File;
    new-instance v4, Ljava/io/File;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v5, ".txt"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v4, v1, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    move-object v3, v4

    .line 154
    .local v3, "textFile":Ljava/io/File;
    new-instance v4, Ljava/io/FileOutputStream;

    invoke-direct {v4, v3}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 155
    .local v4, "fos":Ljava/io/FileOutputStream;
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Uploader: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "\nDescription: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->getBytes()[B

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/io/FileOutputStream;->write([B)V

    .line 156
    invoke-virtual {v4}, Ljava/io/FileOutputStream;->close()V

    .line 158
    return-object v2
.end method

.method private dispatchTakePictureIntent()V
    .registers 7

    .line 92
    iget-object v0, p0, Lcom/example/alzai/MainActivity;->etUploaderName:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    .line 93
    .local v0, "uploaderName":Ljava/lang/String;
    iget-object v1, p0, Lcom/example/alzai/MainActivity;->etDescription:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    .line 95
    .local v1, "description":Ljava/lang/String;
    new-instance v2, Landroid/content/Intent;

    const-string v3, "android.media.action.IMAGE_CAPTURE"

    invoke-direct {v2, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 96
    .local v2, "takePictureIntent":Landroid/content/Intent;
    invoke-virtual {p0}, Lcom/example/alzai/MainActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/content/Intent;->resolveActivity(Landroid/content/pm/PackageManager;)Landroid/content/ComponentName;

    move-result-object v3

    if-eqz v3, :cond_66

    .line 98
    :try_start_25
    invoke-direct {p0, v0, v1}, Lcom/example/alzai/MainActivity;->createImageFile(Ljava/lang/String;Ljava/lang/String;)Ljava/io/File;

    move-result-object v3

    iput-object v3, p0, Lcom/example/alzai/MainActivity;->photoFile:Ljava/io/File;

    .line 99
    iget-object v3, p0, Lcom/example/alzai/MainActivity;->photoFile:Ljava/io/File;

    if-eqz v3, :cond_5d

    .line 100
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/example/alzai/MainActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ".fileprovider"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lcom/example/alzai/MainActivity;->photoFile:Ljava/io/File;

    invoke-static {p0, v3, v4}, Landroidx/core/content/FileProvider;->getUriForFile(Landroid/content/Context;Ljava/lang/String;Ljava/io/File;)Landroid/net/Uri;

    move-result-object v3

    iput-object v3, p0, Lcom/example/alzai/MainActivity;->photoUri:Landroid/net/Uri;

    .line 101
    const-string v3, "output"

    iget-object v4, p0, Lcom/example/alzai/MainActivity;->photoUri:Landroid/net/Uri;

    invoke-virtual {v2, v3, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    .line 102
    const/4 v3, 0x1

    invoke-virtual {p0, v2, v3}, Lcom/example/alzai/MainActivity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_5d
    .catch Ljava/io/IOException; {:try_start_25 .. :try_end_5d} :catch_5e

    .line 106
    :cond_5d
    goto :goto_66

    .line 104
    :catch_5e
    move-exception v3

    .line 105
    .local v3, "ex":Ljava/io/IOException;
    const-string v4, "Camera"

    const-string v5, "Error creating file"

    invoke-static {v4, v5, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 108
    .end local v3    # "ex":Ljava/io/IOException;
    :cond_66
    :goto_66
    return-void
.end method

.method private getDataColumn(Landroid/content/Context;Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;
    .registers 14
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "uri"    # Landroid/net/Uri;
    .param p3, "selection"    # Ljava/lang/String;
    .param p4, "selectionArgs"    # [Ljava/lang/String;

    .line 129
    const-string v0, "_data"

    const/4 v1, 0x0

    .line 131
    .local v1, "cursor":Landroid/database/Cursor;
    const/4 v2, 0x1

    :try_start_4
    new-array v5, v2, [Ljava/lang/String;

    const/4 v2, 0x0

    aput-object v0, v5, v2

    .line 132
    .local v5, "projection":[Ljava/lang/String;
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    const/4 v8, 0x0

    move-object v4, p2

    move-object v6, p3

    move-object v7, p4

    invoke-virtual/range {v3 .. v8}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v2

    move-object v1, v2

    .line 133
    if-eqz v1, :cond_2c

    invoke-interface {v1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v2

    if-eqz v2, :cond_2c

    .line 134
    invoke-interface {v1, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v0

    .line 135
    .local v0, "columnIndex":I
    invoke-interface {v1, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2
    :try_end_26
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_26} :catch_34
    .catchall {:try_start_4 .. :try_end_26} :catchall_32

    .line 140
    if-eqz v1, :cond_2b

    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    .line 135
    :cond_2b
    return-object v2

    .line 140
    .end local v0    # "columnIndex":I
    .end local v5    # "projection":[Ljava/lang/String;
    :cond_2c
    if-eqz v1, :cond_3b

    :goto_2e
    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    goto :goto_3b

    :catchall_32
    move-exception v0

    goto :goto_3d

    .line 137
    :catch_34
    move-exception v0

    .line 138
    .local v0, "e":Ljava/lang/Exception;
    :try_start_35
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V
    :try_end_38
    .catchall {:try_start_35 .. :try_end_38} :catchall_32

    .line 140
    .end local v0    # "e":Ljava/lang/Exception;
    if-eqz v1, :cond_3b

    goto :goto_2e

    .line 142
    :cond_3b
    :goto_3b
    const/4 v0, 0x0

    return-object v0

    .line 140
    :goto_3d
    if-eqz v1, :cond_42

    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    .line 141
    :cond_42
    throw v0
.end method

.method private getFileFromContentUri(Landroid/net/Uri;)Ljava/io/File;
    .registers 9
    .param p1, "contentUri"    # Landroid/net/Uri;

    .line 215
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Lcom/example/alzai/MainActivity;->getCacheDir()Ljava/io/File;

    move-result-object v1

    const-string v2, "temp_image.jpg"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 216
    .local v0, "file":Ljava/io/File;
    :try_start_b
    invoke-virtual {p0}, Lcom/example/alzai/MainActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    invoke-virtual {v1, p1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object v1
    :try_end_13
    .catch Ljava/lang/Exception; {:try_start_b .. :try_end_13} :catch_48

    .line 217
    .local v1, "inputStream":Ljava/io/InputStream;
    :try_start_13
    new-instance v2, Ljava/io/FileOutputStream;

    invoke-direct {v2, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_18
    .catchall {:try_start_13 .. :try_end_18} :catchall_3c

    .line 218
    .local v2, "outputStream":Ljava/io/FileOutputStream;
    const/16 v3, 0x400

    :try_start_1a
    new-array v3, v3, [B

    .line 220
    .local v3, "buffer":[B
    :goto_1c
    invoke-virtual {v1, v3}, Ljava/io/InputStream;->read([B)I

    move-result v4

    move v5, v4

    .local v5, "bytesRead":I
    const/4 v6, -0x1

    if-eq v4, v6, :cond_29

    .line 222
    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4, v5}, Ljava/io/FileOutputStream;->write([BII)V
    :try_end_28
    .catchall {:try_start_1a .. :try_end_28} :catchall_32

    goto :goto_1c

    .line 224
    .end local v3    # "buffer":[B
    .end local v5    # "bytesRead":I
    :cond_29
    :try_start_29
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V
    :try_end_2c
    .catchall {:try_start_29 .. :try_end_2c} :catchall_3c

    .end local v2    # "outputStream":Ljava/io/FileOutputStream;
    if-eqz v1, :cond_31

    :try_start_2e
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_31
    .catch Ljava/lang/Exception; {:try_start_2e .. :try_end_31} :catch_48

    .line 226
    .end local v1    # "inputStream":Ljava/io/InputStream;
    :cond_31
    goto :goto_4c

    .line 216
    .restart local v1    # "inputStream":Ljava/io/InputStream;
    .restart local v2    # "outputStream":Ljava/io/FileOutputStream;
    :catchall_32
    move-exception v3

    :try_start_33
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V
    :try_end_36
    .catchall {:try_start_33 .. :try_end_36} :catchall_37

    goto :goto_3b

    :catchall_37
    move-exception v4

    :try_start_38
    invoke-virtual {v3, v4}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local v0    # "file":Ljava/io/File;
    .end local v1    # "inputStream":Ljava/io/InputStream;
    .end local p1    # "contentUri":Landroid/net/Uri;
    :goto_3b
    throw v3
    :try_end_3c
    .catchall {:try_start_38 .. :try_end_3c} :catchall_3c

    .end local v2    # "outputStream":Ljava/io/FileOutputStream;
    .restart local v0    # "file":Ljava/io/File;
    .restart local v1    # "inputStream":Ljava/io/InputStream;
    .restart local p1    # "contentUri":Landroid/net/Uri;
    :catchall_3c
    move-exception v2

    if-eqz v1, :cond_47

    :try_start_3f
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_42
    .catchall {:try_start_3f .. :try_end_42} :catchall_43

    goto :goto_47

    :catchall_43
    move-exception v3

    :try_start_44
    invoke-virtual {v2, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local v0    # "file":Ljava/io/File;
    .end local p1    # "contentUri":Landroid/net/Uri;
    :cond_47
    :goto_47
    throw v2
    :try_end_48
    .catch Ljava/lang/Exception; {:try_start_44 .. :try_end_48} :catch_48

    .line 224
    .end local v1    # "inputStream":Ljava/io/InputStream;
    .restart local v0    # "file":Ljava/io/File;
    .restart local p1    # "contentUri":Landroid/net/Uri;
    :catch_48
    move-exception v1

    .line 225
    .local v1, "e":Ljava/lang/Exception;
    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V

    .line 227
    .end local v1    # "e":Ljava/lang/Exception;
    :goto_4c
    return-object v0
.end method

.method private getRealPathFromURI(Landroid/net/Uri;)Ljava/lang/String;
    .registers 4
    .param p1, "uri"    # Landroid/net/Uri;

    .line 203
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1d

    if-lt v0, v1, :cond_f

    .line 204
    invoke-direct {p0, p1}, Lcom/example/alzai/MainActivity;->getFileFromContentUri(Landroid/net/Uri;)Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 206
    :cond_f
    const/4 v0, 0x0

    invoke-direct {p0, p0, p1, v0, v0}, Lcom/example/alzai/MainActivity;->getDataColumn(Landroid/content/Context;Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private openGallery()V
    .registers 4

    .line 112
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.PICK"

    sget-object v2, Landroid/provider/MediaStore$Images$Media;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 113
    .local v0, "pickIntent":Landroid/content/Intent;
    const/4 v1, 0x2

    invoke-virtual {p0, v0, v1}, Lcom/example/alzai/MainActivity;->startActivityForResult(Landroid/content/Intent;I)V

    .line 114
    return-void
.end method

.method private resetFields()V
    .registers 3

    .line 197
    iget-object v0, p0, Lcom/example/alzai/MainActivity;->etUploaderName:Landroid/widget/EditText;

    const-string v1, ""

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 198
    iget-object v0, p0, Lcom/example/alzai/MainActivity;->etDescription:Landroid/widget/EditText;

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 199
    iget-object v0, p0, Lcom/example/alzai/MainActivity;->imageView:Landroid/widget/ImageView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 200
    return-void
.end method

.method private uploadImage(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)V
    .registers 10
    .param p1, "imageFile"    # Ljava/io/File;
    .param p2, "uploaderName"    # Ljava/lang/String;
    .param p3, "description"    # Ljava/lang/String;

    .line 162
    new-instance v0, Lokhttp3/OkHttpClient;

    invoke-direct {v0}, Lokhttp3/OkHttpClient;-><init>()V

    .line 163
    .local v0, "client":Lokhttp3/OkHttpClient;
    new-instance v1, Lokhttp3/MultipartBody$Builder;

    invoke-direct {v1}, Lokhttp3/MultipartBody$Builder;-><init>()V

    sget-object v2, Lokhttp3/MultipartBody;->FORM:Lokhttp3/MediaType;

    .line 164
    invoke-virtual {v1, v2}, Lokhttp3/MultipartBody$Builder;->setType(Lokhttp3/MediaType;)Lokhttp3/MultipartBody$Builder;

    move-result-object v1

    .line 165
    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    const-string v3, "image/*"

    invoke-static {v3}, Lokhttp3/MediaType;->parse(Ljava/lang/String;)Lokhttp3/MediaType;

    move-result-object v3

    invoke-static {p1, v3}, Lokhttp3/RequestBody;->create(Ljava/io/File;Lokhttp3/MediaType;)Lokhttp3/RequestBody;

    move-result-object v3

    const-string v4, "image"

    invoke-virtual {v1, v4, v2, v3}, Lokhttp3/MultipartBody$Builder;->addFormDataPart(Ljava/lang/String;Ljava/lang/String;Lokhttp3/RequestBody;)Lokhttp3/MultipartBody$Builder;

    move-result-object v1

    .line 166
    const-string v2, "uploader_name"

    invoke-virtual {v1, v2, p2}, Lokhttp3/MultipartBody$Builder;->addFormDataPart(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/MultipartBody$Builder;

    move-result-object v1

    .line 167
    const-string v2, "description"

    invoke-virtual {v1, v2, p3}, Lokhttp3/MultipartBody$Builder;->addFormDataPart(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/MultipartBody$Builder;

    move-result-object v1

    .line 168
    invoke-virtual {v1}, Lokhttp3/MultipartBody$Builder;->build()Lokhttp3/MultipartBody;

    move-result-object v1

    .line 170
    .local v1, "requestBody":Lokhttp3/RequestBody;
    new-instance v2, Lokhttp3/Request$Builder;

    invoke-direct {v2}, Lokhttp3/Request$Builder;-><init>()V

    .line 171
    const-string v3, "http://192.168.170.6:4000/upload"

    invoke-virtual {v2, v3}, Lokhttp3/Request$Builder;->url(Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v2

    .line 172
    invoke-virtual {v2, v1}, Lokhttp3/Request$Builder;->post(Lokhttp3/RequestBody;)Lokhttp3/Request$Builder;

    move-result-object v2

    .line 173
    invoke-virtual {v2}, Lokhttp3/Request$Builder;->build()Lokhttp3/Request;

    move-result-object v2

    .line 174
    .local v2, "request":Lokhttp3/Request;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Uploader Name: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "Upload Debug"

    invoke-static {v4, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 175
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Description: "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v4, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 176
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Image File: "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v4, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 177
    invoke-virtual {v0, v2}, Lokhttp3/OkHttpClient;->newCall(Lokhttp3/Request;)Lokhttp3/Call;

    move-result-object v3

    new-instance v4, Lcom/example/alzai/MainActivity$1;

    invoke-direct {v4, p0}, Lcom/example/alzai/MainActivity$1;-><init>(Lcom/example/alzai/MainActivity;)V

    invoke-interface {v3, v4}, Lokhttp3/Call;->enqueue(Lokhttp3/Callback;)V

    .line 193
    return-void
.end method


# virtual methods
.method synthetic lambda$onCreate$0$com-example-alzai-MainActivity(Landroid/view/View;)V
    .registers 2
    .param p1, "view"    # Landroid/view/View;

    .line 65
    invoke-direct {p0}, Lcom/example/alzai/MainActivity;->dispatchTakePictureIntent()V

    return-void
.end method

.method synthetic lambda$onCreate$1$com-example-alzai-MainActivity(Landroid/view/View;)V
    .registers 2
    .param p1, "view"    # Landroid/view/View;

    .line 68
    invoke-direct {p0}, Lcom/example/alzai/MainActivity;->openGallery()V

    return-void
.end method

.method synthetic lambda$onCreate$2$com-example-alzai-MainActivity(Landroid/view/View;)V
    .registers 6
    .param p1, "view"    # Landroid/view/View;

    .line 72
    iget-object v0, p0, Lcom/example/alzai/MainActivity;->photoUri:Landroid/net/Uri;

    const/4 v1, 0x0

    if-eqz v0, :cond_34

    .line 73
    iget-object v0, p0, Lcom/example/alzai/MainActivity;->photoUri:Landroid/net/Uri;

    invoke-direct {p0, v0}, Lcom/example/alzai/MainActivity;->getRealPathFromURI(Landroid/net/Uri;)Ljava/lang/String;

    move-result-object v0

    .line 74
    .local v0, "filePath":Ljava/lang/String;
    if-eqz v0, :cond_2a

    .line 75
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/example/alzai/MainActivity;->etUploaderName:Landroid/widget/EditText;

    invoke-virtual {v2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/example/alzai/MainActivity;->etDescription:Landroid/widget/EditText;

    invoke-virtual {v3}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v1, v2, v3}, Lcom/example/alzai/MainActivity;->uploadImage(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_33

    .line 77
    :cond_2a
    const-string v2, "Unable to get file path"

    invoke-static {p0, v2, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/Toast;->show()V

    .line 79
    .end local v0    # "filePath":Ljava/lang/String;
    :goto_33
    goto :goto_3d

    .line 80
    :cond_34
    const-string v0, "No image selected"

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 82
    :goto_3d
    return-void
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .registers 6
    .param p1, "requestCode"    # I
    .param p2, "resultCode"    # I
    .param p3, "data"    # Landroid/content/Intent;

    .line 118
    invoke-super {p0, p1, p2, p3}, Landroidx/appcompat/app/AppCompatActivity;->onActivityResult(IILandroid/content/Intent;)V

    .line 119
    const/4 v0, -0x1

    if-ne p2, v0, :cond_33

    .line 120
    const/4 v0, 0x1

    if-ne p1, v0, :cond_19

    .line 121
    invoke-static {p0}, Lcom/bumptech/glide/Glide;->with(Landroidx/fragment/app/FragmentActivity;)Lcom/bumptech/glide/RequestManager;

    move-result-object v0

    iget-object v1, p0, Lcom/example/alzai/MainActivity;->photoUri:Landroid/net/Uri;

    invoke-virtual {v0, v1}, Lcom/bumptech/glide/RequestManager;->load(Landroid/net/Uri;)Lcom/bumptech/glide/RequestBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/example/alzai/MainActivity;->imageView:Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Lcom/bumptech/glide/RequestBuilder;->into(Landroid/widget/ImageView;)Lcom/bumptech/glide/request/target/ViewTarget;

    goto :goto_33

    .line 122
    :cond_19
    const/4 v0, 0x2

    if-ne p1, v0, :cond_33

    if-eqz p3, :cond_33

    .line 123
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v0

    iput-object v0, p0, Lcom/example/alzai/MainActivity;->photoUri:Landroid/net/Uri;

    .line 124
    invoke-static {p0}, Lcom/bumptech/glide/Glide;->with(Landroidx/fragment/app/FragmentActivity;)Lcom/bumptech/glide/RequestManager;

    move-result-object v0

    iget-object v1, p0, Lcom/example/alzai/MainActivity;->photoUri:Landroid/net/Uri;

    invoke-virtual {v0, v1}, Lcom/bumptech/glide/RequestManager;->load(Landroid/net/Uri;)Lcom/bumptech/glide/RequestBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/example/alzai/MainActivity;->imageView:Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Lcom/bumptech/glide/RequestBuilder;->into(Landroid/widget/ImageView;)Lcom/bumptech/glide/request/target/ViewTarget;

    .line 127
    :cond_33
    :goto_33
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 8
    .param p1, "savedInstanceState"    # Landroid/os/Bundle;

    .line 49
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V

    .line 50
    sget v0, Lcom/example/alzai/R$layout;->activity_main:I

    invoke-virtual {p0, v0}, Lcom/example/alzai/MainActivity;->setContentView(I)V

    .line 52
    sget v0, Lcom/example/alzai/R$id;->imageView:I

    invoke-virtual {p0, v0}, Lcom/example/alzai/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/example/alzai/MainActivity;->imageView:Landroid/widget/ImageView;

    .line 53
    sget v0, Lcom/example/alzai/R$id;->etUploaderName:I

    invoke-virtual {p0, v0}, Lcom/example/alzai/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Lcom/example/alzai/MainActivity;->etUploaderName:Landroid/widget/EditText;

    .line 54
    sget v0, Lcom/example/alzai/R$id;->etDescription:I

    invoke-virtual {p0, v0}, Lcom/example/alzai/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Lcom/example/alzai/MainActivity;->etDescription:Landroid/widget/EditText;

    .line 55
    sget v0, Lcom/example/alzai/R$id;->btnCamera:I

    invoke-virtual {p0, v0}, Lcom/example/alzai/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    .line 56
    .local v0, "btnCamera":Landroid/widget/Button;
    sget v1, Lcom/example/alzai/R$id;->btnGallery:I

    invoke-virtual {p0, v1}, Lcom/example/alzai/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/Button;

    .line 57
    .local v1, "btnGallery":Landroid/widget/Button;
    sget v2, Lcom/example/alzai/R$id;->btnUpload:I

    invoke-virtual {p0, v2}, Lcom/example/alzai/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/Button;

    .line 60
    .local v2, "btnUpload":Landroid/widget/Button;
    invoke-direct {p0}, Lcom/example/alzai/MainActivity;->checkPermissions()Z

    move-result v3

    if-nez v3, :cond_56

    .line 61
    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/String;

    const/4 v4, 0x0

    const-string v5, "android.permission.CAMERA"

    aput-object v5, v3, v4

    const/4 v4, 0x1

    const-string v5, "android.permission.READ_EXTERNAL_STORAGE"

    aput-object v5, v3, v4

    const/16 v4, 0x64

    invoke-static {p0, v3, v4}, Landroidx/core/app/ActivityCompat;->requestPermissions(Landroid/app/Activity;[Ljava/lang/String;I)V

    .line 65
    :cond_56
    new-instance v3, Lcom/example/alzai/MainActivity$$ExternalSyntheticLambda0;

    invoke-direct {v3, p0}, Lcom/example/alzai/MainActivity$$ExternalSyntheticLambda0;-><init>(Lcom/example/alzai/MainActivity;)V

    invoke-virtual {v0, v3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 68
    new-instance v3, Lcom/example/alzai/MainActivity$$ExternalSyntheticLambda1;

    invoke-direct {v3, p0}, Lcom/example/alzai/MainActivity$$ExternalSyntheticLambda1;-><init>(Lcom/example/alzai/MainActivity;)V

    invoke-virtual {v1, v3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 71
    new-instance v3, Lcom/example/alzai/MainActivity$$ExternalSyntheticLambda2;

    invoke-direct {v3, p0}, Lcom/example/alzai/MainActivity$$ExternalSyntheticLambda2;-><init>(Lcom/example/alzai/MainActivity;)V

    invoke-virtual {v2, v3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 83
    return-void
.end method

.method public steps(Landroid/view/View;)V
    .registers 4
    .param p1, "view"    # Landroid/view/View;

    .line 210
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/example/alzai/StepTrackerActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 211
    .local v0, "intent":Landroid/content/Intent;
    invoke-virtual {p0, v0}, Lcom/example/alzai/MainActivity;->startActivity(Landroid/content/Intent;)V

    .line 212
    return-void
.end method
