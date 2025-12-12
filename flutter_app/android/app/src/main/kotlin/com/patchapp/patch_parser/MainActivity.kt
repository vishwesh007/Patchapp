package com.patchapp.patch_parser

import android.content.ComponentName
import android.content.Context
import android.content.Intent
import android.content.ServiceConnection
import android.os.IBinder
import android.util.Log
import dalvik.system.DexClassLoader
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel
import java.io.File
import java.lang.reflect.Method

class MainActivity : FlutterActivity() {
    private val DEX_CHANNEL = "com.patchparser/dex_executor"
    private val SERVICE_CHANNEL = "com.patchparser/executor_service"
    private val TAG = "DexExecutor"
    
    private var executorService: PatchExecutorService? = null
    private var serviceConnection: ServiceConnection? = null

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        
        // DEX Executor Channel
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, DEX_CHANNEL).setMethodCallHandler { call, result ->
            when (call.method) {
                "isAvailable" -> {
                    result.success(true)
                }
                "executeDex" -> {
                    val dexPath = call.argument<String>("dexPath")
                    val mainClass = call.argument<String>("mainClass")
                    val entrance = call.argument<String>("entrance")
                    val workingDir = call.argument<String>("workingDir")
                    val param = call.argument<String>("param")
                    
                    if (dexPath == null || mainClass == null || entrance == null || workingDir == null) {
                        result.error("INVALID_ARGS", "Missing required arguments", null)
                        return@setMethodCallHandler
                    }
                    
                    try {
                        val output = executeDexFile(dexPath, mainClass, entrance, workingDir, param)
                        result.success(mapOf("success" to true, "output" to output))
                    } catch (e: Exception) {
                        Log.e(TAG, "DEX execution failed", e)
                        result.success(mapOf("success" to false, "error" to e.message))
                    }
                }
                else -> {
                    result.notImplemented()
                }
            }
        }
        
        // Executor Service Channel
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, SERVICE_CHANNEL).setMethodCallHandler { call, result ->
            when (call.method) {
                "startService" -> {
                    val patchName = call.argument<String>("patchName") ?: "Patch"
                    val totalBlocks = call.argument<Int>("totalBlocks") ?: 0
                    startExecutorService(patchName, totalBlocks)
                    result.success(true)
                }
                "updateProgress" -> {
                    val blockIndex = call.argument<Int>("blockIndex") ?: 0
                    val blockName = call.argument<String>("blockName") ?: ""
                    executorService?.updateProgress(blockIndex, blockName)
                    result.success(true)
                }
                "completeExecution" -> {
                    val success = call.argument<Boolean>("success") ?: false
                    val summary = call.argument<String>("summary") ?: ""
                    executorService?.completeExecution(success, summary)
                    result.success(true)
                }
                "stopService" -> {
                    stopExecutorService()
                    result.success(true)
                }
                else -> {
                    result.notImplemented()
                }
            }
        }
    }
    
    private fun startExecutorService(patchName: String, totalBlocks: Int) {
        val serviceIntent = Intent(this, PatchExecutorService::class.java)
        startService(serviceIntent)
        
        serviceConnection = object : ServiceConnection {
            override fun onServiceConnected(name: ComponentName?, binder: IBinder?) {
                executorService = (binder as PatchExecutorService.LocalBinder).getService()
                executorService?.startExecution(patchName, totalBlocks)
            }
            
            override fun onServiceDisconnected(name: ComponentName?) {
                executorService = null
            }
        }
        
        bindService(serviceIntent, serviceConnection!!, Context.BIND_AUTO_CREATE)
    }
    
    private fun stopExecutorService() {
        executorService?.stopExecution()
        serviceConnection?.let { unbindService(it) }
        serviceConnection = null
        executorService = null
        
        val serviceIntent = Intent(this, PatchExecutorService::class.java)
        stopService(serviceIntent)
    }
    
    override fun onDestroy() {
        super.onDestroy()
        serviceConnection?.let { unbindService(it) }
    }

    private fun executeDexFile(
        dexPath: String,
        mainClass: String,
        entrance: String,
        workingDir: String,
        param: String?
    ): String {
        val dexFile = File(dexPath)
        if (!dexFile.exists()) {
            throw Exception("DEX file not found: $dexPath")
        }

        // Create optimized DEX output directory
        val optimizedDir = File(cacheDir, "dex_optimized")
        if (!optimizedDir.exists()) {
            optimizedDir.mkdirs()
        }

        // Load DEX file
        val classLoader = DexClassLoader(
            dexFile.absolutePath,
            optimizedDir.absolutePath,
            null,
            classLoader
        )

        // Load the main class
        val loadedClass = classLoader.loadClass(mainClass)
        
        // Create instance
        val instance = loadedClass.getDeclaredConstructor(Context::class.java, String::class.java)
            .newInstance(this, workingDir)

        // Find and invoke the entrance method
        val methods = loadedClass.declaredMethods
        var targetMethod: Method? = null
        
        for (method in methods) {
            if (method.name == entrance || method.name.contains(entrance, ignoreCase = true)) {
                targetMethod = method
                break
            }
        }

        if (targetMethod == null) {
            // Try to find a method that matches the entrance name pattern
            targetMethod = loadedClass.getMethod(entrance)
        }

        if (targetMethod != null) {
            targetMethod.isAccessible = true
            val paramCount = targetMethod.parameterTypes.size
            
            val result = when (paramCount) {
                0 -> targetMethod.invoke(instance)
                1 -> targetMethod.invoke(instance, param)
                else -> targetMethod.invoke(instance, *arrayOf(param))
            }
            
            Log.d(TAG, "DEX execution completed: $mainClass.$entrance")
            return result?.toString() ?: "Executed successfully"
        } else {
            throw Exception("Method not found: $entrance in $mainClass")
        }
    }
}
