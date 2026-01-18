package com.example.demo_rust_bridge

import android.graphics.Bitmap
import android.graphics.BitmapFactory
import android.graphics.Canvas
import android.graphics.ColorMatrix
import android.graphics.ColorMatrixColorFilter
import android.graphics.Paint
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel
import android.os.SystemClock
import java.io.FileOutputStream

class MainActivity : FlutterActivity() {
	override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
		super.configureFlutterEngine(flutterEngine)
		MethodChannel(
			flutterEngine.dartExecutor.binaryMessenger,
			"image_native"
		).setMethodCallHandler { call, result ->
			when (call.method) {
				"grayImage" -> {
					val src = call.argument<String>("src")
					val dst = call.argument<String>("dst")
					if (src.isNullOrEmpty() || dst.isNullOrEmpty()) {
						result.error("ARG_ERROR", "src/dst is null or empty", null)
						return@setMethodCallHandler
					}
					Thread {
						try {
							val startNs = SystemClock.elapsedRealtimeNanos()
							val bitmap = BitmapFactory.decodeFile(src)
								?: throw Exception("Cannot decode src image")
							val width = bitmap.width
							val height = bitmap.height
							val outBitmap = Bitmap.createBitmap(width, height, Bitmap.Config.ARGB_8888)
							val canvas = Canvas(outBitmap)
							val cm = ColorMatrix()
							cm.setSaturation(0f)
							val paint = Paint()
							paint.colorFilter = ColorMatrixColorFilter(cm)
							canvas.drawBitmap(bitmap, 0f, 0f, paint)

							FileOutputStream(dst).use { fos ->
								outBitmap.compress(Bitmap.CompressFormat.PNG, 100, fos)
							}
							val endNs = SystemClock.elapsedRealtimeNanos()
							val durMs = (endNs - startNs) / 1_000_000
							runOnUiThread { result.success(durMs.toInt()) }
						} catch (e: Exception) {
							runOnUiThread { result.error("NATIVE_ERROR", e.message, null) }
						}
					}.start()
				}
				else -> result.notImplemented()
			}
		}
	}
}
