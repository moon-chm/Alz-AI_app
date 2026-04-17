.class public Lcom/example/alzai/StepTrackerActivity;
.super Landroidx/appcompat/app/AppCompatActivity;
.source "StepTrackerActivity.java"

# interfaces
.implements Landroid/hardware/SensorEventListener;


# static fields
.field private static final ACTIVITY_RECOGNITION_REQUEST:I = 0x1


# instance fields
.field private btnResetSteps:Landroid/widget/Button;

.field private progressBar:Landroid/widget/ProgressBar;

.field private sensorManager:Landroid/hardware/SensorManager;

.field private stepCount:I

.field private stepSensor:Landroid/hardware/Sensor;

.field private tvStepCount:Landroid/widget/TextView;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 21
    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatActivity;-><init>()V

    .line 27
    const/4 v0, 0x0

    iput v0, p0, Lcom/example/alzai/StepTrackerActivity;->stepCount:I

    return-void
.end method

.method private initStepSensor()V
    .registers 4

    .line 61
    iget-object v0, p0, Lcom/example/alzai/StepTrackerActivity;->sensorManager:Landroid/hardware/SensorManager;

    if-eqz v0, :cond_22

    .line 62
    iget-object v0, p0, Lcom/example/alzai/StepTrackerActivity;->sensorManager:Landroid/hardware/SensorManager;

    const/16 v1, 0x13

    invoke-virtual {v0, v1}, Landroid/hardware/SensorManager;->getDefaultSensor(I)Landroid/hardware/Sensor;

    move-result-object v0

    iput-object v0, p0, Lcom/example/alzai/StepTrackerActivity;->stepSensor:Landroid/hardware/Sensor;

    .line 63
    iget-object v0, p0, Lcom/example/alzai/StepTrackerActivity;->stepSensor:Landroid/hardware/Sensor;

    if-eqz v0, :cond_1b

    .line 64
    iget-object v0, p0, Lcom/example/alzai/StepTrackerActivity;->sensorManager:Landroid/hardware/SensorManager;

    iget-object v1, p0, Lcom/example/alzai/StepTrackerActivity;->stepSensor:Landroid/hardware/Sensor;

    const/4 v2, 0x2

    invoke-virtual {v0, p0, v1, v2}, Landroid/hardware/SensorManager;->registerListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;I)Z

    goto :goto_22

    .line 66
    :cond_1b
    iget-object v0, p0, Lcom/example/alzai/StepTrackerActivity;->tvStepCount:Landroid/widget/TextView;

    const-string v1, "Step Sensor Not Available"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 69
    :cond_22
    :goto_22
    return-void
.end method

.method private updateStepCount()V
    .registers 4

    .line 80
    iget-object v0, p0, Lcom/example/alzai/StepTrackerActivity;->tvStepCount:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Steps: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/example/alzai/StepTrackerActivity;->stepCount:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 81
    iget-object v0, p0, Lcom/example/alzai/StepTrackerActivity;->progressBar:Landroid/widget/ProgressBar;

    iget v1, p0, Lcom/example/alzai/StepTrackerActivity;->stepCount:I

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setProgress(I)V

    .line 82
    return-void
.end method


# virtual methods
.method synthetic lambda$onCreate$0$com-example-alzai-StepTrackerActivity(Landroid/view/View;)V
    .registers 3
    .param p1, "v"    # Landroid/view/View;

    .line 55
    const/4 v0, 0x0

    iput v0, p0, Lcom/example/alzai/StepTrackerActivity;->stepCount:I

    .line 56
    invoke-direct {p0}, Lcom/example/alzai/StepTrackerActivity;->updateStepCount()V

    .line 57
    return-void
.end method

.method public onAccuracyChanged(Landroid/hardware/Sensor;I)V
    .registers 3
    .param p1, "sensor"    # Landroid/hardware/Sensor;
    .param p2, "accuracy"    # I

    .line 87
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 6
    .param p1, "savedInstanceState"    # Landroid/os/Bundle;

    .line 32
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V

    .line 33
    sget v0, Lcom/example/alzai/R$layout;->activity_step_tracker:I

    invoke-virtual {p0, v0}, Lcom/example/alzai/StepTrackerActivity;->setContentView(I)V

    .line 35
    sget v0, Lcom/example/alzai/R$id;->tvStepCount:I

    invoke-virtual {p0, v0}, Lcom/example/alzai/StepTrackerActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/example/alzai/StepTrackerActivity;->tvStepCount:Landroid/widget/TextView;

    .line 36
    sget v0, Lcom/example/alzai/R$id;->progressBar:I

    invoke-virtual {p0, v0}, Lcom/example/alzai/StepTrackerActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ProgressBar;

    iput-object v0, p0, Lcom/example/alzai/StepTrackerActivity;->progressBar:Landroid/widget/ProgressBar;

    .line 37
    sget v0, Lcom/example/alzai/R$id;->btnResetSteps:I

    invoke-virtual {p0, v0}, Lcom/example/alzai/StepTrackerActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lcom/example/alzai/StepTrackerActivity;->btnResetSteps:Landroid/widget/Button;

    .line 39
    const-string v0, "sensor"

    invoke-virtual {p0, v0}, Lcom/example/alzai/StepTrackerActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/SensorManager;

    iput-object v0, p0, Lcom/example/alzai/StepTrackerActivity;->sensorManager:Landroid/hardware/SensorManager;

    .line 42
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1d

    if-lt v0, v1, :cond_4c

    .line 43
    const-string v0, "android.permission.ACTIVITY_RECOGNITION"

    invoke-static {p0, v0}, Landroidx/core/content/ContextCompat;->checkSelfPermission(Landroid/content/Context;Ljava/lang/String;)I

    move-result v1

    if-eqz v1, :cond_48

    .line 45
    const/4 v1, 0x1

    new-array v2, v1, [Ljava/lang/String;

    const/4 v3, 0x0

    aput-object v0, v2, v3

    invoke-static {p0, v2, v1}, Landroidx/core/app/ActivityCompat;->requestPermissions(Landroid/app/Activity;[Ljava/lang/String;I)V

    goto :goto_4f

    .line 48
    :cond_48
    invoke-direct {p0}, Lcom/example/alzai/StepTrackerActivity;->initStepSensor()V

    goto :goto_4f

    .line 51
    :cond_4c
    invoke-direct {p0}, Lcom/example/alzai/StepTrackerActivity;->initStepSensor()V

    .line 54
    :goto_4f
    iget-object v0, p0, Lcom/example/alzai/StepTrackerActivity;->btnResetSteps:Landroid/widget/Button;

    new-instance v1, Lcom/example/alzai/StepTrackerActivity$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/example/alzai/StepTrackerActivity$$ExternalSyntheticLambda0;-><init>(Lcom/example/alzai/StepTrackerActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 58
    return-void
.end method

.method protected onPause()V
    .registers 2

    .line 91
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onPause()V

    .line 92
    iget-object v0, p0, Lcom/example/alzai/StepTrackerActivity;->sensorManager:Landroid/hardware/SensorManager;

    invoke-virtual {v0, p0}, Landroid/hardware/SensorManager;->unregisterListener(Landroid/hardware/SensorEventListener;)V

    .line 93
    return-void
.end method

.method public onRequestPermissionsResult(I[Ljava/lang/String;[I)V
    .registers 6
    .param p1, "requestCode"    # I
    .param p2, "permissions"    # [Ljava/lang/String;
    .param p3, "grantResults"    # [I

    .line 106
    invoke-super {p0, p1, p2, p3}, Landroidx/appcompat/app/AppCompatActivity;->onRequestPermissionsResult(I[Ljava/lang/String;[I)V

    .line 107
    const/4 v0, 0x1

    if-ne p1, v0, :cond_1b

    .line 108
    array-length v0, p3

    const/4 v1, 0x0

    if-lez v0, :cond_12

    aget v0, p3, v1

    if-nez v0, :cond_12

    .line 109
    invoke-direct {p0}, Lcom/example/alzai/StepTrackerActivity;->initStepSensor()V

    goto :goto_1b

    .line 111
    :cond_12
    const-string v0, "Permission Denied. Steps won\'t be counted!"

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 114
    :cond_1b
    :goto_1b
    return-void
.end method

.method protected onResume()V
    .registers 4

    .line 97
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onResume()V

    .line 98
    iget-object v0, p0, Lcom/example/alzai/StepTrackerActivity;->stepSensor:Landroid/hardware/Sensor;

    if-eqz v0, :cond_f

    .line 99
    iget-object v0, p0, Lcom/example/alzai/StepTrackerActivity;->sensorManager:Landroid/hardware/SensorManager;

    iget-object v1, p0, Lcom/example/alzai/StepTrackerActivity;->stepSensor:Landroid/hardware/Sensor;

    const/4 v2, 0x2

    invoke-virtual {v0, p0, v1, v2}, Landroid/hardware/SensorManager;->registerListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;I)Z

    .line 101
    :cond_f
    return-void
.end method

.method public onSensorChanged(Landroid/hardware/SensorEvent;)V
    .registers 4
    .param p1, "event"    # Landroid/hardware/SensorEvent;

    .line 73
    iget-object v0, p1, Landroid/hardware/SensorEvent;->sensor:Landroid/hardware/Sensor;

    invoke-virtual {v0}, Landroid/hardware/Sensor;->getType()I

    move-result v0

    const/16 v1, 0x13

    if-ne v0, v1, :cond_15

    .line 74
    iget-object v0, p1, Landroid/hardware/SensorEvent;->values:[F

    const/4 v1, 0x0

    aget v0, v0, v1

    float-to-int v0, v0

    iput v0, p0, Lcom/example/alzai/StepTrackerActivity;->stepCount:I

    .line 75
    invoke-direct {p0}, Lcom/example/alzai/StepTrackerActivity;->updateStepCount()V

    .line 77
    :cond_15
    return-void
.end method
