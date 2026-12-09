[09.12.2026 15:04] -: #!/usr/bin/env bash
set -e

export ANDROID_SDK_ROOT="${ANDROID_SDK_ROOT:-/usr/local/lib/android/sdk}"
export ANDROID_HOME="${ANDROID_HOME:-$ANDROID_SDK_ROOT}"

rm -rf app/src/main/java/uz/furqatjon/xauusdrobot/*.kt
mkdir -p app/src/main/java/uz/furqatjon/xauusdrobot
mkdir -p app/src/main/res/layout
mkdir -p app/src/main/res/values
mkdir -p app/src/main/assets

cat <<'EOF' > settings.gradle.kts
pluginManagement {
  repositories {
    google()
    mavenCentral()
    gradlePluginPortal()
  }
}
dependencyResolutionManagement {
  repositoriesMode.set(RepositoriesMode.FAIL_ON_PROJECT_REPOS)
  repositories {
    google()
    mavenCentral()
  }
}
rootProject.name = "XAUUSDRobot"
include(":app")
EOF

cat <<'EOF' > build.gradle.kts
plugins {
  id("com.android.application") version "8.2.2" apply false
  id("org.jetbrains.kotlin.android") version "1.9.22" apply false
}
EOF

cat <<'EOF' > gradle.properties
org.gradle.jvmargs=-Xmx2048m
android.useAndroidX=true
EOF

cat <<'EOF' > app/build.gradle.kts
plugins {
  id("com.android.application")
  id("org.jetbrains.kotlin.android")
}

android {
  namespace = "uz.furqatjon.xauusdrobot"
  compileSdk = 34

  defaultConfig {
    applicationId = "uz.furqatjon.xauusdrobot"
    minSdk = 24
    targetSdk = 34
    versionCode = 6
    versionName = "6.0"
  }

  compileOptions {
    sourceCompatibility = JavaVersion.VERSION_17
    targetCompatibility = JavaVersion.VERSION_17
  }

  kotlinOptions {
    jvmTarget = "17"
  }
}

dependencies {
  implementation("androidx.core:core-ktx:1.12.0")
  implementation("androidx.appcompat:appcompat:1.6.1")
}
EOF

cat <<'EOF' > app/src/main/res/values/strings.xml
<?xml version="1.0" encoding="utf-8"?>
<resources>
  <string name="app_name">XAUUSD AI Robot</string>
</resources>
EOF

cat <<'EOF' > app/src/main/AndroidManifest.xml
<?xml version="1.0" encoding="utf-8"?>
<manifest xmlns:android="http://schemas.android.com/apk/res/android">
  <uses-permission android:name="android.permission.INTERNET" />
  <uses-permission android:name="android.permission.FOREGROUND_SERVICE" />
  <uses-permission android:name="android.permission.FOREGROUND_SERVICE_DATA_SYNC" />
  <uses-permission android:name="android.permission.POST_NOTIFICATIONS" />
  <uses-permission android:name="android.permission.WAKE_LOCK" />

  <application
      android:allowBackup="true"
      android:label="@string/app_name"
      android:usesCleartextTraffic="true"
      android:theme="@style/Theme.AppCompat.DayNight.NoActionBar">

    <activity
        android:name=".MainActivity"
        android:exported="true">
      <intent-filter>
        <action android:name="android.intent.action.MAIN" />
        <category android:name="android.intent.category.LAUNCHER" />
      </intent-filter>
    </activity>

    <service
        android:name=".TradingBackgroundService"
        android:enabled="true"
        android:exported="false"
        android:foregroundServiceType="dataSync" />
  </application>
</manifest>
EOF

cat <<'EOF' > app/src/main/assets/chart.html
<!DOCTYPE html>
<html>
<body style="margin:0;padding:0;background:#131722;">
<div id="tv_chart" style="width:100vw;height:100vh;"></div>
<script src="https://s3.tradingview.com/tv.js"></script>
<script>
function loadTf(tf) {
  document.getElementById("tv_chart").innerHTML = "";
  new TradingView.widget({
    "autosize": true,
    "symbol": "OANDA:XAUUSD",
    "interval": tf,
    "timezone": "Asia/Tashkent",
    "theme": "dark",
    "style": "1",
    "locale": "ru",
    "container_id": "tv_chart"
  });
}
loadTf("15");
</script>
</body>
</html>
EOF

cat <<'EOF' > app/src/main/res/layout/activity_main.xml
<?xml version="1.0" encoding="utf-8"?>
<ScrollView xmlns:android="http://schemas.android.com/apk/res/android"
    android:layout_width="match_parent"
    android:layout_height="match_parent"
    android:background="#0F141E">

  <LinearLayout
      android:layout_width="match_parent"
      android:layout_height="wrap_content"
      android:orientation="vertical"
      android:padding="14dp">
[09.12.2026 15:04] -: <TextView
        android:id="@+id/tvAccountBadge"
        android:layout_width="match_parent"
        android:layout_height="wrap_content"
        android:background="#37474F"
        android:gravity="center"
        android:padding="10dp"
        android:text="AKKAUNT ULANMAGAN"
        android:textColor="#FFFFFF"
        android:textSize="18sp"
        android:textStyle="bold" />

    <TextView
        android:id="@+id/tvBalance"
        android:layout_width="match_parent"
        android:layout_height="wrap_content"
        android:layout_marginTop="6dp"
        android:gravity="center"
        android:text="Balans: $0.00 | Risk: 9% | 40 Limit Grid"
        android:textColor="#B0BEC5"
        android:textSize="13sp" />

    <EditText
        android:id="@+id/etServerUrl"
        android:layout_width="match_parent"
        android:layout_height="wrap_content"
        android:layout_marginTop="10dp"
        android:hint="PC Backend URL (http://192.168.1.50:5000)"
        android:inputType="textUri"
        android:textColor="#FFFFFF"
        android:textColorHint="#78909C" />

    <EditText
        android:id="@+id/etLogin"
        android:layout_width="match_parent"
        android:layout_height="wrap_content"
        android:hint="MT5 Login ID"
        android:inputType="number"
        android:textColor="#FFFFFF"
        android:textColorHint="#78909C" />

    <EditText
        android:id="@+id/etPassword"
        android:layout_width="match_parent"
        android:layout_height="wrap_content"
        android:hint="MT5 Parol"
        android:inputType="textPassword"
        android:textColor="#FFFFFF"
        android:textColorHint="#78909C" />

    <EditText
        android:id="@+id/etServer"
        android:layout_width="match_parent"
        android:layout_height="wrap_content"
        android:hint="Broker Server"
        android:textColor="#FFFFFF"
        android:textColorHint="#78909C" />

    <Button
        android:id="@+id/btnConnect"
        android:layout_width="match_parent"
        android:layout_height="wrap_content"
        android:text="MT5 Akkauntga Ulash va Robotni Yoqish" />

    <LinearLayout
        android:layout_width="match_parent"
        android:layout_height="wrap_content"
        android:layout_marginTop="12dp"
        android:gravity="center_vertical"
        android:orientation="horizontal">

      <TextView
          android:layout_width="wrap_content"
          android:layout_height="wrap_content"
          android:text="Taymfrem: "
          android:textColor="#FFFFFF"
          android:textStyle="bold" />

      <Spinner
          android:id="@+id/spinnerTimeframe"
          android:layout_width="120dp"
          android:layout_height="40dp"
          android:background="#263238" />
    </LinearLayout>

    <WebView
        android:id="@+id/chartWebView"
        android:layout_width="match_parent"
        android:layout_height="340dp"
        android:layout_marginTop="8dp" />

    <EditText
        android:id="@+id/etObsidianLink"
        android:layout_width="match_parent"
        android:layout_height="wrap_content"
        android:layout_marginTop="12dp"
        android:hint="Obsidian Vault URL (obsidian://open?vault=Trading)"
        android:textColor="#FFFFFF"
        android:textColorHint="#78909C" />

    <Button
        android:id="@+id/btnOpenObsidian"
        android:layout_width="match_parent"
        android:layout_height="wrap_content"
        android:text="Obsidian Xotirani Ochish" />

  </LinearLayout>
</ScrollView>
EOF

cat <<'EOF' > app/src/main/java/uz/furqatjon/xauusdrobot/NetworkHelper.kt
package uz.furqatjon.xauusdrobot

import java.io.BufferedReader
import java.io.InputStreamReader
import java.io.OutputStreamWriter
import java.net.HttpURLConnection
import java.net.URL
[09.12.2026 15:04] -: object NetworkHelper {
  fun get(urlStr: String): String {
    val url = URL(urlStr)
    val conn = url.openConnection() as HttpURLConnection
    conn.requestMethod = "GET"
    conn.connectTimeout = 8000
    conn.readTimeout = 8000
    val reader = BufferedReader(InputStreamReader(conn.inputStream))
    val text = reader.readText()
    reader.close()
    conn.disconnect()
    return text
  }

  fun postJson(urlStr: String, jsonBody: String): String {
    val url = URL(urlStr)
    val conn = url.openConnection() as HttpURLConnection
    conn.requestMethod = "POST"
    conn.connectTimeout = 8000
    conn.readTimeout = 8000
    conn.doOutput = true
    conn.setRequestProperty("Content-Type", "application/json; charset=UTF-8")
    val writer = OutputStreamWriter(conn.outputStream, "UTF-8")
    writer.write(jsonBody)
    writer.flush()
    writer.close()
    val reader = BufferedReader(InputStreamReader(conn.inputStream))
    val text = reader.readText()
    reader.close()
    conn.disconnect()
    return text
  }
}
EOF

cat <<'EOF' > app/src/main/java/uz/furqatjon/xauusdrobot/TradingBackgroundService.kt
package uz.furqatjon.xauusdrobot

import android.app.NotificationChannel
import android.app.NotificationManager
import android.app.Service
import android.content.Intent
import android.os.Build
import android.os.Handler
import android.os.IBinder
import android.os.Looper
import androidx.core.app.NotificationCompat
import org.json.JSONObject

class TradingBackgroundService : Service() {

  private val handler = Handler(Looper.getMainLooper())
  private var serverUrl = "http://127.0.0.1:5000"

  private val monitorRunnable = object : Runnable {
    override fun run() {
      checkBotStatus()
      handler.postDelayed(this, 10000)
    }
  }

  override fun onCreate() {
    super.onCreate()
    startForegroundNotification("XAUUSD Robot fonda ishlamoqda...")
    handler.post(monitorRunnable)
  }

  override fun onStartCommand(intent: Intent?, flags: Int, startId: Int): Int {
    val extraUrl = intent?.getStringExtra("server_url")
    if (extraUrl != null && extraUrl.trim().isNotEmpty()) {
      serverUrl = extraUrl.trim().trimEnd('/')
    }
    return START_STICKY
  }

  private fun startForegroundNotification(contentText: String) {
    val channelId = "xauusd_robot_channel"
    if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
      val channel = NotificationChannel(
        channelId,
        "XAUUSD Trading Robot",
        NotificationManager.IMPORTANCE_LOW
      )
      val manager = getSystemService(NotificationManager::class.java)
      manager.createNotificationChannel(channel)
    }

    val notification = NotificationCompat.Builder(this, channelId)
      .setContentTitle("XAUUSD AI SMC Robot (9% Risk)")
      .setContentText(contentText)
      .setSmallIcon(android.R.drawable.ic_dialog_info)
      .setOngoing(true)
      .build()

    startForeground(1, notification)
  }

  private fun checkBotStatus() {
    Thread {
      try {
        val body = NetworkHelper.get(serverUrl + "/status")
        val json = JSONObject(body)
        val accType = json.optString("account_type", "NOMA'LUM")
        val balance = json.optDouble("balance", 0.0)
        val tf = json.optString("timeframe", "M15")
        startForegroundNotification(accType + " | Balans: $" + balance + " | TF: " + tf)
      } catch (e: Exception) {
      }
    }.start()
  }

  override fun onBind(intent: Intent?): IBinder? {
    return null
  }
}
EOF

cat <<'EOF' > app/src/main/java/uz/furqatjon/xauusdrobot/MainActivity.kt
package uz.furqatjon.xauusdrobot

import android.content.Context
import android.content.Intent
import android.graphics.Color
import android.net.Uri
import android.os.Build
import android.os.Bundle
import android.view.View
import android.webkit.WebSettings
[09.12.2026 15:04] -: import android.webkit.WebView
import android.webkit.WebViewClient
import android.widget.AdapterView
import android.widget.ArrayAdapter
import android.widget.Button
import android.widget.EditText
import android.widget.Spinner
import android.widget.TextView
import android.widget.Toast
import androidx.appcompat.app.AppCompatActivity
import org.json.JSONObject

class MainActivity : AppCompatActivity() {

  private lateinit var chartWebView: WebView
  private lateinit var tvAccountBadge: TextView
  private lateinit var tvBalance: TextView
  private lateinit var etServerUrl: EditText

  private fun currentServerUrl(): String {
    val raw = etServerUrl.text.toString().trim().trimEnd('/')
    if (raw.isEmpty()) {
      return "http://127.0.0.1:5000"
    }
    return raw
  }

  override fun onCreate(savedInstanceState: Bundle?) {
    super.onCreate(savedInstanceState)
    setContentView(R.layout.activity_main)

    val prefs = getSharedPreferences("xauusd_robot_prefs", Context.MODE_PRIVATE)

    tvAccountBadge = findViewById(R.id.tvAccountBadge)
    tvBalance = findViewById(R.id.tvBalance)
    chartWebView = findViewById(R.id.chartWebView)
    etServerUrl = findViewById(R.id.etServerUrl)
    val etLogin = findViewById<EditText>(R.id.etLogin)
    val etPassword = findViewById<EditText>(R.id.etPassword)
    val etServer = findViewById<EditText>(R.id.etServer)
    val etObsidian = findViewById<EditText>(R.id.etObsidianLink)
    val btnConnect = findViewById<Button>(R.id.btnConnect)
    val btnOpenObsidian = findViewById<Button>(R.id.btnOpenObsidian)
    val spinnerTf = findViewById<Spinner>(R.id.spinnerTimeframe)

    etServerUrl.setText(prefs.getString("server_url", "http://127.0.0.1:5000"))
    etObsidian.setText(prefs.getString("obsidian_url", "obsidian://open"))

    val serviceIntent = Intent(this, TradingBackgroundService::class.java)
    serviceIntent.putExtra("server_url", currentServerUrl())
    if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
      startForegroundService(serviceIntent)
    } else {
      startService(serviceIntent)
    }

    val timeframes = arrayOf("1", "5", "15", "30", "60", "240", "D")
    val tfNames = arrayOf("M1", "M5", "M15", "M30", "H1", "H4", "D1")
    spinnerTf.adapter = ArrayAdapter(this, android.R.layout.simple_spinner_dropdown_item, tfNames)

    chartWebView.settings.javaScriptEnabled = true
    chartWebView.settings.cacheMode = WebSettings.LOAD_DEFAULT
    chartWebView.webViewClient = object : WebViewClient() {
      override fun onPageFinished(view: WebView?, url: String?) {
        chartWebView.loadUrl("javascript:loadTf('15')")
      }
    }
    chartWebView.loadUrl("file:///android_asset/chart.html")

    spinnerTf.onItemSelectedListener = object : AdapterView.OnItemSelectedListener {
      override fun onItemSelected(parent: AdapterView<*>?, view: View?, pos: Int, id: Long) {
        val tvInterval = timeframes[pos]
        chartWebView.loadUrl("javascript:loadTf('" + tvInterval + "')")
        sendTimeframeToBot(tfNames[pos])
      }

      override fun onNothingSelected(parent: AdapterView<*>?) {
      }
    }

    btnConnect.setOnClickListener {
      val baseUrl = currentServerUrl()
      prefs.edit().putString("server_url", baseUrl).apply()

      val bgIntent = Intent(this, TradingBackgroundService::class.java)
      bgIntent.putExtra("server_url", baseUrl)
      if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
        startForegroundService(bgIntent)
      } else {
        startService(bgIntent)
      }

      val json = JSONObject()
      json.put("login", etLogin.text.toString().trim())
      json.put("password", etPassword.text.toString())
      json.put("server", etServer.text.toString().trim())
      loginToMt5(baseUrl, json.toString())
    }

    btnOpenObsidian.setOnClickListener {
[09.12.2026 15:04] -: var link = etObsidian.text.toString().trim()
      if (link.isEmpty()) {
        link = "obsidian://open"
      }
      prefs.edit().putString("obsidian_url", link).apply()
      try {
        startActivity(Intent(Intent.ACTION_VIEW, Uri.parse(link)))
      } catch (e: Exception) {
        Toast.makeText(this, "Obsidian ilovasi topilmadi", Toast.LENGTH_SHORT).show()
      }
    }
  }

  private fun loginToMt5(baseUrl: String, jsonPayload: String) {
    Thread {
      try {
        val resp = NetworkHelper.postJson(baseUrl + "/login", jsonPayload)
        val resJson = JSONObject(resp)
        val accType = resJson.optString("account_type", "XATO")
        val balance = resJson.optDouble("balance", 0.0)

        runOnUiThread {
          tvAccountBadge.text = accType
          tvBalance.text = "Balans: $" + balance + " (Risk: 9%)"
          if (accType.contains("DEMO")) {
            tvAccountBadge.setBackgroundColor(Color.parseColor("#FF9800"))
          } else if (accType.contains("REAL")) {
            tvAccountBadge.setBackgroundColor(Color.parseColor("#4CAF50"))
          }
        }
      } catch (e: Exception) {
        runOnUiThread {
          Toast.makeText(this, "Serverga ulanib bo'lmadi", Toast.LENGTH_SHORT).show()
        }
      }
    }.start()
  }

  private fun sendTimeframeToBot(tf: String) {
    val baseUrl = currentServerUrl()
    Thread {
      try {
        val json = JSONObject()
        json.put("timeframe", tf)
        NetworkHelper.postJson(baseUrl + "/set_timeframe", json.toString())
      } catch (e: Exception) {
      }
    }.start()
  }
}
EOF

if [ ! -f "./gradlew" ]; then
  gradle wrapper --gradle-version 8.4 --distribution-type bin
fi

chmod +x gradlew
./gradlew assembleDebug --no-daemon
