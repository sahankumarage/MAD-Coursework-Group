class HealthAnalyzerService {
  
  // --- Advanced Heart Analysis ---
  static Map<String, dynamic> analyzeHeartHealth(Map<String, dynamic> metrics) {
    double totalCholesterol = metrics['total_cholesterol'] ?? 0;
    double ldl = metrics['ldl'] ?? 0;
    double systolicBP = metrics['systolic_bp'] ?? 120;
    double diastolicBP = metrics['diastolic_bp'] ?? 80;
    
    // Scoring Algorithm (0 - 100)
    // Base Score: 100
    // Deductions based on deviation from norm
    double score = 100;
    List<String> analysis = [];
    String risk = 'Low';

    // 1. Cholesterol Impact (40% Weight)
    if (ldl > 160) {
      score -= 25;
      analysis.add("High LDL (-25 pts): Your 'Bad' Cholesterol is significantly elevated.");
    } else if (ldl > 130) {
      score -= 10;
      analysis.add("Borderline LDL (-10 pts): Monitor your saturated fat intake.");
    }

    if (totalCholesterol > 240) {
       score -= 15;
       analysis.add("High Total Cholesterol (-15 pts): Overall lipid profile is concerning.");
    }

    // 2. Blood Pressure Impact (40% Weight)
    if (systolicBP > 140 || diastolicBP > 90) {
      score -= 30;
      analysis.add("Hypertension (-30 pts): High Blood Pressure detected. Reduce salt.");
      risk = 'High';
    } else if (systolicBP > 120 && systolicBP < 140) {
      score -= 10;
      analysis.add("Pre-Hypertension (-10 pts): BP is slightly elevated.");
    }

    // Risk Classification based on Score
    if (score < 60) {
      risk = 'High';
    } else if (score < 85) {
      risk = 'Moderate';
    } else {
      risk = 'Low';
    }
    
    // Clamp Score
    score = score.clamp(0, 100);

    return {
      'risk': risk,
      'score': score,
      'recommendations': _getHeartRecs(risk),
      'analysis': analysis,
    };
  }

  static List<String> _getHeartRecs(String risk) {
    if (risk == 'High') return ["Strict DASH Diet", "Consult Cardiologist immediately", "Limit Sodium < 1500mg/day"];
    if (risk == 'Moderate') return ["Reduce Red Meat", "30 mins daily brisk walk", "Limit Alcohol"];
    return ["Maintain healthy diet", "Regular screenings", "Stay active"];
  }

  // --- Advanced Diabetes Analysis ---
  static Map<String, dynamic> analyzeDiabetes(Map<String, dynamic> metrics) {
    double fastingSugar = metrics['fasting_sugar'] ?? 0;
    double postMealSugar = metrics['post_meal_sugar'] ?? 0;
    double hba1c = metrics['hba1c'] ?? 0;

    double score = 100;
    List<String> analysis = [];
    String risk = 'Low';

    // 1. Fasting Sugar (35% Weight)
    if (fastingSugar > 126) {
      score -= 35;
      analysis.add("High Fasting Sugar (-35 pts): Indicates diabetes/poor control.");
      risk = 'High';
    } else if (fastingSugar > 100) {
      score -= 15;
      analysis.add("Elevated Fasting Sugar (-15 pts): Pre-diabetic range.");
    }

    // 2. HbA1c (45% Weight - Long term control)
    if (hba1c > 7.0) {
      score -= 40;
      analysis.add("High HbA1c (-40 pts): Long-term control is poor.");
      risk = 'High';
    } else if (hba1c > 5.7) {
      score -= 15;
      analysis.add("Elevated HbA1c (-15 pts): Warning sign for insulin resistance.");
    }

    // 3. Post Meal (20% Weight)
    if (postMealSugar > 200) {
       score -= 20;
       analysis.add("Sugar Spike (-20 pts): Dangerous post-meal spike.");
    }

    // Risk Classification
    if (score < 60) risk = 'High';
    else if (score < 85) risk = 'Moderate';
    else risk = 'Low';
    
    score = score.clamp(0, 100);

    return {
      'risk': risk,
      'score': score,
      'recommendations': _getDiabetesRecs(risk),
      'analysis': analysis,
    };
  }

  static List<String> _getDiabetesRecs(String risk) {
    if (risk == 'High') return ["Strict Low-Carb Diet", "Monitor Ketones", "Daily Foot Check"];
    if (risk == 'Moderate') return ["Focus on Low GI Foods", "Resistance Training", "Weight Loss (5-10%)"];
    return ["Balanced Plate Method", "Regular Exercise", "Yearly Eye Exam"];
  }

  static String getWorkoutAdvice(String condition, String risk) {
    if (condition == 'Heart') {
      if (risk == 'High') return "Supervised Cardiac Rehab or Light Walking Only.";
      if (risk == 'Moderate') return "Zone 2 Cardio (Conversational Pace).";
      return "HIIT & Strength Training Allowed.";
    } else if (condition == 'Diabetes') {
      if (risk == 'High') return "Walk 15 mins after every meal to lower spikes.";
      return "Mix of Cardio and Weights to improve insulin sensitivity.";
    }
    return "Stay Active.";
  }

  static String getMealAdvice(String condition, String risk) {
    if (condition == 'Heart') {
      if (risk == 'High') return "Plant-based or Mediterranean Diet heavily recommended.";
      return "Heart Healthy: Omega-3 rich foods, Fiber > 30g/day.";
    } else if (condition == 'Diabetes') {
      if (risk == 'High') return "Ketogenic or Very Low Carb (<50g/day).";
      if (risk == 'Moderate') return "Low Glycemic Index foods only. No white carbs.";
      return "Portion Control and Balanced Macros.";
    }
    return "Balanced Diet.";
  }
}
