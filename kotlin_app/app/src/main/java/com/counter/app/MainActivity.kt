package com.counter.app

import android.content.Context
import android.graphics.Typeface
import android.os.Bundle
import android.view.HapticFeedbackConstants
import android.view.View
import android.widget.Button
import android.widget.TextView
import androidx.appcompat.app.AppCompatActivity
import androidx.core.content.res.ResourcesCompat
import java.math.BigInteger

class MainActivity : AppCompatActivity() {
    
    private lateinit var counterText: TextView
    private lateinit var decreaseButton: Button
    private lateinit var countButton: Button
    private lateinit var resetButton: Button
    
    private var counter: BigInteger = BigInteger.ZERO
    private val counterKey = "infinite_counter_value"
    
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        setContentView(R.layout.activity_main)
        
        // Initialize views
        counterText = findViewById(R.id.counterText)
        decreaseButton = findViewById(R.id.decreaseButton)
        countButton = findViewById(R.id.countButton)
        resetButton = findViewById(R.id.resetButton)
        
        // Set custom font from assets
        try {
            val typeface = Typeface.createFromAsset(assets, "fonts/OneUI6DefaultFont_SEC-VF.ttf")
            counterText.typeface = typeface
            decreaseButton.typeface = typeface
            countButton.typeface = typeface
            resetButton.typeface = typeface
        } catch (e: Exception) {
            // Font not found, try fallback from res/font
            try {
                val fallbackTypeface = ResourcesCompat.getFont(this, R.font.oneui6)
                counterText.typeface = fallbackTypeface
                decreaseButton.typeface = fallbackTypeface
                countButton.typeface = fallbackTypeface
                resetButton.typeface = fallbackTypeface
            } catch (e2: Exception) {
                // Use default font
            }
        }
        
        // Load saved counter value
        loadCounter()
        
        // Set click listeners
        countButton.setOnClickListener { handleCount() }
        decreaseButton.setOnClickListener { handleDecrease() }
        resetButton.setOnClickListener { handleReset() }
        
        // Update UI
        updateUI()
    }
    
    private fun loadCounter() {
        val prefs = getSharedPreferences("CounterPrefs", Context.MODE_PRIVATE)
        val value = prefs.getString(counterKey, null)
        if (value != null) {
            try {
                counter = BigInteger(value)
            } catch (e: Exception) {
                counter = BigInteger.ZERO
            }
        }
    }
    
    private fun saveCounter() {
        val prefs = getSharedPreferences("CounterPrefs", Context.MODE_PRIVATE)
        prefs.edit().putString(counterKey, counter.toString()).apply()
    }
    
    private fun handleCount() {
        // Haptic feedback
        countButton.performHapticFeedback(HapticFeedbackConstants.VIRTUAL_KEY)
        
        counter = counter.add(BigInteger.ONE)
        updateUI()
        saveCounter()
    }
    
    private fun handleDecrease() {
        // Prevent counter from going below 0
        if (counter <= BigInteger.ZERO) {
            return
        }
        
        // Haptic feedback
        decreaseButton.performHapticFeedback(HapticFeedbackConstants.VIRTUAL_KEY)
        
        counter = counter.subtract(BigInteger.ONE)
        updateUI()
        saveCounter()
    }
    
    private fun handleReset() {
        // Stronger haptic feedback for reset
        resetButton.performHapticFeedback(HapticFeedbackConstants.LONG_PRESS)
        
        counter = BigInteger.ZERO
        updateUI()
        saveCounter()
    }
    
    private fun formatNumber(num: BigInteger): String {
        val numStr = num.toString()
        return numStr.reversed()
            .chunked(3)
            .joinToString(",")
            .reversed()
    }
    
    private fun updateUI() {
        counterText.text = formatNumber(counter)
        
        // Enable/disable decrease button based on counter value
        decreaseButton.isEnabled = counter > BigInteger.ZERO
    }
}

