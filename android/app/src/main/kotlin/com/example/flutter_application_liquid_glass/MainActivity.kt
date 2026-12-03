package com.example.flutter_application_liquid_glass

import android.os.Bundle
import android.view.View
import android.view.ViewGroup
import io.flutter.embedding.android.FlutterActivity

class MainActivity : FlutterActivity() {
  override fun onCreate(savedInstanceState: Bundle?) {
    super.onCreate(savedInstanceState)
    // MIUI/HyperOS 的窗口级 overscroll 拉伸会把 Flutter 的 GL 画面整体缩放，
    // 导致玻璃着色器采样错位（高光消失、底部出现黑块）。关闭所有 View 的回弹。
    window.decorView.post {
      disableOverscroll(window.decorView)
    }
  }

  private fun disableOverscroll(view: View) {
    view.overScrollMode = View.OVER_SCROLL_NEVER
    if (view is ViewGroup) {
      for (i in 0 until view.childCount) {
        disableOverscroll(view.getChildAt(i))
      }
    }
  }
}
