import React, { useState, useEffect } from "react";
import {
  Text,
  View,
  StyleSheet,
  TouchableOpacity,
  StatusBar,
  Platform,
} from "react-native";
import AsyncStorage from "@react-native-async-storage/async-storage";
import * as Haptics from "expo-haptics";

const COUNTER_KEY = "@infinite_counter_value";

export default function Index() {
  const [counter, setCounter] = useState<bigint>(BigInt(0));

  // Load counter value from storage on mount
  useEffect(() => {
    loadCounter();
  }, []);

  // Save counter value whenever it changes
  useEffect(() => {
    saveCounter();
  }, [counter]);

  const loadCounter = async () => {
    try {
      const value = await AsyncStorage.getItem(COUNTER_KEY);
      if (value !== null) {
        setCounter(BigInt(value));
      }
    } catch (error) {
      console.error("Error loading counter:", error);
    }
  };

  const saveCounter = async () => {
    try {
      await AsyncStorage.setItem(COUNTER_KEY, counter.toString());
    } catch (error) {
      console.error("Error saving counter:", error);
    }
  };

  const handleCount = async () => {
    // Haptic feedback
    if (Platform.OS === "android") {
      await Haptics.impactAsync(Haptics.ImpactFeedbackStyle.Medium);
    }

    // Increment counter
    setCounter((prev) => prev + BigInt(1));
  };

  const handleDecrease = async () => {
    // Haptic feedback
    if (Platform.OS === "android") {
      await Haptics.impactAsync(Haptics.ImpactFeedbackStyle.Medium);
    }

    // Decrement counter
    setCounter((prev) => prev - BigInt(1));
  };

  const handleReset = async () => {
    // Stronger haptic feedback for reset
    if (Platform.OS === "android") {
      await Haptics.notificationAsync(Haptics.NotificationFeedbackType.Warning);
    }

    // Reset to 0
    setCounter(BigInt(0));
  };

  // Format large numbers with commas for readability
  const formatNumber = (num: bigint): string => {
    return num.toString().replace(/\B(?=(\d{3})+(?!\d))/g, ",");
  };

  return (
    <View style={styles.container}>
      <StatusBar barStyle="light-content" backgroundColor="#010101" />

      {/* Counter Display */}
      <View style={styles.displayContainer}>
        <Text style={styles.counterText}>{formatNumber(counter)}</Text>
      </View>

      {/* Buttons Container */}
      <View style={styles.buttonsContainer}>
        <View style={styles.mainButtonsRow}>
          <TouchableOpacity
            style={styles.decreaseButton}
            onPress={handleDecrease}
            activeOpacity={0.7}
          >
            <Text style={styles.buttonText}>Kurangi</Text>
          </TouchableOpacity>

          <TouchableOpacity
            style={styles.countButton}
            onPress={handleCount}
            activeOpacity={0.7}
          >
            <Text style={styles.buttonText}>Hitung</Text>
          </TouchableOpacity>
        </View>

        <TouchableOpacity
          style={styles.resetButton}
          onPress={handleReset}
          activeOpacity={0.7}
        >
          <Text style={styles.resetButtonText}>Reset</Text>
        </TouchableOpacity>
      </View>
    </View>
  );
}

const styles = StyleSheet.create({
  container: {
    flex: 1,
    backgroundColor: "#010101",
    justifyContent: "space-between",
    paddingTop: 60,
    paddingBottom: 40,
    paddingHorizontal: 20,
  },
  displayContainer: {
    flex: 1,
    justifyContent: "center",
    alignItems: "center",
  },
  counterText: {
    fontSize: 96,
    fontWeight: "700",
    color: "#FFFFFF",
    textAlign: "center",
    letterSpacing: -2,
    // Use the new font
    fontFamily: "OneUI6",
  },
  buttonsContainer: {
    gap: 16,
    alignItems: "center",
  },
  mainButtonsRow: {
    flexDirection: "row",
    gap: 16,
    width: "100%",
  },
  decreaseButton: {
    flex: 1,
    backgroundColor: "#d39bf4",
    paddingVertical: 20,
    borderRadius: 50,
    alignItems: "center",
    justifyContent: "center",
    elevation: 2,
  },
  countButton: {
    flex: 1,
    backgroundColor: "#d39bf4",
    paddingVertical: 20,
    borderRadius: 50,
    alignItems: "center",
    justifyContent: "center",
    elevation: 2,
  },
  resetButton: {
    width: "50%",
    backgroundColor: "#010101",
    borderWidth: 2,
    borderColor: "#0b0b0b",
    paddingVertical: 20,
    borderRadius: 16,
    alignItems: "center",
    justifyContent: "center",
    elevation: 2,
  },
  buttonText: {
    fontSize: 20,
    fontWeight: "700",
    color: "#FFFFFF",
    letterSpacing: 1,
    // Use the new font
    fontFamily: "OneUI6",
  },
  resetButtonText: {
    fontSize: 20,
    fontWeight: "700",
    color: "#656565",
    letterSpacing: 1,
    // Use the new font
    fontFamily: "OneUI6",
  },
});
