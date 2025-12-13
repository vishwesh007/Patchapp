package com.patchapp.patch_parser

import android.content.ComponentName
import android.content.Context
import android.content.Intent
import android.content.ServiceConnection
import android.os.Build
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
                    @Suppress("UNCHECKED_CAST")
                    val variables = call.argument<Map<String, String>>("variables") ?: emptyMap()
                    
                    if (dexPath == null || mainClass == null || entrance == null || workingDir == null) {
                        result.error("INVALID_ARGS", "Missing required arguments", null)
                        return@setMethodCallHandler
                    }
                    
                    try {
                        val output = executeDexFile(dexPath, mainClass, entrance, workingDir, param, variables)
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
        param: String?,
        variables: Map<String, String>
    ): String {
        Log.d(TAG, "=== DEX Execution Start ===")
        Log.d(TAG, "DEX path: $dexPath")
        Log.d(TAG, "Main class: $mainClass")
        Log.d(TAG, "Entrance: $entrance")
        Log.d(TAG, "Working dir: $workingDir")
        Log.d(TAG, "Param: $param")
        Log.d(TAG, "Variables: $variables")
        
        val dexFile = File(dexPath)
        if (!dexFile.exists()) {
            throw Exception("DEX file not found: $dexPath")
        }

        // Android 14+ requires DEX files to be read-only before loading
        // This is a security requirement to prevent tampering
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.UPSIDE_DOWN_CAKE) {
            if (!dexFile.setReadOnly()) {
                Log.w(TAG, "Failed to set DEX file as read-only, attempting to load anyway")
            } else {
                Log.d(TAG, "DEX file set to read-only for Android 14+ compatibility")
            }
        }

        // Create optimized DEX output directory
        val optimizedDir = File(cacheDir, "dex_optimized")
        if (!optimizedDir.exists()) {
            optimizedDir.mkdirs()
        }
        
        // Make optimized directory read-only on Android 14+ as well
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.UPSIDE_DOWN_CAKE) {
            optimizedDir.setReadOnly()
        }

        // Load DEX file
        Log.d(TAG, "Loading DEX with DexClassLoader...")
        val classLoader = DexClassLoader(
            dexFile.absolutePath,
            optimizedDir.absolutePath,
            null,
            classLoader
        )

        // Load the main class
        Log.d(TAG, "Loading class: $mainClass")
        val loadedClass = classLoader.loadClass(mainClass)
        Log.d(TAG, "Class loaded successfully")
        
        // List available constructors for debugging
        val constructors = loadedClass.declaredConstructors
        Log.d(TAG, "Available constructors (${constructors.size}):")
        constructors.forEach { c ->
            Log.d(TAG, "  - ${c.parameterTypes.map { it.simpleName }}")
        }
        
        // List available methods for debugging
        val methods = loadedClass.declaredMethods
        Log.d(TAG, "Available methods (${methods.size}):")
        methods.forEach { m ->
            Log.d(TAG, "  - ${m.name}(${m.parameterTypes.map { it.simpleName }})")
        }
        
        // Try to create instance with various constructors
        val instance = tryCreateInstance(loadedClass, workingDir)
        
        // Find and invoke the entrance method
        return tryInvokeMethod(loadedClass, instance, entrance, workingDir, param, variables)
    }
    
    private fun tryCreateInstance(clazz: Class<*>, workingDir: String): Any? {
        Log.d(TAG, "Attempting to create instance...")
        
        // Try default constructor first
        try {
            val constructor = clazz.getDeclaredConstructor()
            constructor.isAccessible = true
            val instance = constructor.newInstance()
            Log.d(TAG, "Created instance with default constructor")
            return instance
        } catch (e: Exception) {
            Log.d(TAG, "Default constructor failed: ${e.message}")
        }
        
        // Try String constructor (working dir)
        try {
            val constructor = clazz.getDeclaredConstructor(String::class.java)
            constructor.isAccessible = true
            val instance = constructor.newInstance(workingDir)
            Log.d(TAG, "Created instance with String constructor")
            return instance
        } catch (e: Exception) {
            Log.d(TAG, "String constructor failed: ${e.message}")
        }
        
        // Try Context constructor
        try {
            val constructor = clazz.getDeclaredConstructor(Context::class.java)
            constructor.isAccessible = true
            val instance = constructor.newInstance(this)
            Log.d(TAG, "Created instance with Context constructor")
            return instance
        } catch (e: Exception) {
            Log.d(TAG, "Context constructor failed: ${e.message}")
        }
        
        // Try Context + String constructor
        try {
            val constructor = clazz.getDeclaredConstructor(Context::class.java, String::class.java)
            constructor.isAccessible = true
            val instance = constructor.newInstance(this, workingDir)
            Log.d(TAG, "Created instance with Context+String constructor")
            return instance
        } catch (e: Exception) {
            Log.d(TAG, "Context+String constructor failed: ${e.message}")
        }
        
        Log.d(TAG, "No suitable constructor found, will try static methods")
        return null
    }
    
    private fun tryInvokeMethod(
        clazz: Class<*>,
        instance: Any?,
        entrance: String,
        workingDir: String,
        param: String?,
        variables: Map<String, String>
    ): String {
        Log.d(TAG, "Looking for method: $entrance")
        
        // Find all methods that match the entrance name
        val matchingMethods = clazz.declaredMethods.filter { 
            it.name == entrance || it.name.equals(entrance, ignoreCase = true)
        }
        
        Log.d(TAG, "Found ${matchingMethods.size} matching methods")
        
        for (method in matchingMethods) {
            method.isAccessible = true
            val paramTypes = method.parameterTypes
            Log.d(TAG, "Trying method: ${method.name}(${paramTypes.map { it.simpleName }})")
            
            try {
                val result = when {
                    // No parameters
                    paramTypes.isEmpty() -> {
                        if (instance != null) method.invoke(instance)
                        else method.invoke(null)
                    }
                    // Single String parameter
                    paramTypes.size == 1 && paramTypes[0] == String::class.java -> {
                        val arg = param ?: workingDir
                        if (instance != null) method.invoke(instance, arg)
                        else method.invoke(null, arg)
                    }
                    // Single boolean parameter
                    paramTypes.size == 1 && (paramTypes[0] == Boolean::class.java || paramTypes[0] == java.lang.Boolean::class.java) -> {
                        val boolArg = param?.lowercase() == "true"
                        if (instance != null) method.invoke(instance, boolArg)
                        else method.invoke(null, boolArg)
                    }
                    // Context parameter
                    paramTypes.size == 1 && paramTypes[0] == Context::class.java -> {
                        if (instance != null) method.invoke(instance, this)
                        else method.invoke(null, this)
                    }
                    // Context + String
                    paramTypes.size == 2 && paramTypes[0] == Context::class.java && paramTypes[1] == String::class.java -> {
                        if (instance != null) method.invoke(instance, this, param ?: workingDir)
                        else method.invoke(null, this, param ?: workingDir)
                    }
                    // Two strings
                    paramTypes.size == 2 && paramTypes[0] == String::class.java && paramTypes[1] == String::class.java -> {
                        if (instance != null) method.invoke(instance, workingDir, param ?: "")
                        else method.invoke(null, workingDir, param ?: "")
                    }
                    // Three strings (param, workDir, package)
                    paramTypes.size == 3 && paramTypes.all { it == String::class.java } -> {
                        val arg1 = param ?: ""
                        val arg2 = workingDir
                        val arg3 = variables["package"] ?: ""
                        Log.d(TAG, "Invoking with 3 strings: ($arg1, $arg2, $arg3)")
                        if (instance != null) method.invoke(instance, arg1, arg2, arg3)
                        else method.invoke(null, arg1, arg2, arg3)
                    }
                    // Four strings (param, workDir, package, newpackage) - for BinSignatureFix
                    paramTypes.size == 4 && paramTypes.all { it == String::class.java } -> {
                        val arg1 = param ?: ""
                        val arg2 = workingDir
                        val arg3 = variables["package"] ?: ""
                        val arg4 = variables["newpackage"] ?: ""
                        Log.d(TAG, "Invoking with 4 strings: ($arg1, $arg2, $arg3, $arg4)")
                        if (instance != null) method.invoke(instance, arg1, arg2, arg3, arg4)
                        else method.invoke(null, arg1, arg2, arg3, arg4)
                    }
                    else -> {
                        Log.d(TAG, "Unsupported parameter types, skipping")
                        continue
                    }
                }
                
                Log.d(TAG, "=== DEX Execution Success ===")
                Log.d(TAG, "Method: ${method.name}, Result: $result")
                return result?.toString() ?: "Executed successfully (no return value)"
                
            } catch (e: Exception) {
                Log.e(TAG, "Method invocation failed: ${e.message}")
                e.printStackTrace()
            }
        }
        
        // If no matching methods found, try to find any public method
        Log.d(TAG, "No direct match, trying case-insensitive search...")
        for (method in clazz.declaredMethods) {
            if (method.name.contains(entrance, ignoreCase = true)) {
                Log.d(TAG, "Found partial match: ${method.name}")
                method.isAccessible = true
                try {
                    val result = if (method.parameterTypes.isEmpty()) {
                        if (instance != null) method.invoke(instance) else method.invoke(null)
                    } else {
                        continue
                    }
                    Log.d(TAG, "=== DEX Execution Success (partial match) ===")
                    return result?.toString() ?: "Executed successfully"
                } catch (e: Exception) {
                    Log.e(TAG, "Partial match failed: ${e.message}")
                }
            }
        }
        
        throw Exception("Could not invoke method '$entrance' in class '${clazz.name}'. " +
            "Available methods: ${clazz.declaredMethods.map { it.name }}")
    }
}
