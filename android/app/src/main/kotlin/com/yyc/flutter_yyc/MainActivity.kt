package com.yyc.flutter_yyc

import android.os.Handler
import android.os.Looper
import android.os.Process
import io.flutter.embedding.android.FlutterActivity

/**
 * 退出时彻底结束进程，避免 Activity 销毁后进程残留、桌面再开复用半死引擎卡在闪屏。
 */
class MainActivity : FlutterActivity() {

    override fun shouldDestroyEngineWithHost(): Boolean = true

    override fun onDestroy() {
        super.onDestroy()
        if (isFinishing) {
            Handler(Looper.getMainLooper()).post {
                Process.killProcess(Process.myPid())
            }
        }
    }
}
