# Backend Schema Documentation (Node.js + MongoDB)

This document outlines the proposed MongoDB schema for transitioning from local Hive storage to a cloud-based backend.

## 1. User Collection
Stores user profile, authentication, and core settings.

```json
{
  "_id": "ObjectId",
  "email": "String (Unique)",
  "passwordHash": "String",
  "profile": {
    "heightCm": "Number",
    "weightKg": "Number",
    "age": "Number",
    "gender": "String (male|female)",
    "activityLevel": "String (sedentary|light|moderate|active|veryActive)",
    "goal": "String (loseWeight|maintain|gainMuscle)"
  },
  "targets": {
    "dailyCalorieGoal": "Number",
    "proteinGramGoal": "Number",
    "carbsGramGoal": "Number",
    "fatsGramGoal": "Number"
  },
  "createdAt": "Date",
  "updatedAt": "Date"
}
```

## 2. Workouts Collection
Stores individual workout sessions.

```json
{
  "_id": "ObjectId",
  "userId": "ObjectId (Ref: User)",
  "name": "String",
  "durationMinutes": "Number",
  "caloriesBurned": "Number",
  "date": "Date",
  "exercises": [
    {
      "name": "String",
      "sets": "Number",
      "reps": "Number",
      "weightKg": "Number"
    }
  ],
  "createdAt": "Date"
}
```

## 3. Meals Collection
Stores nutrition logs.

```json
{
  "_id": "ObjectId",
  "userId": "ObjectId (Ref: User)",
  "name": "String",
  "calories": "Number",
  "proteinGrams": "Number",
  "carbsGrams": "Number",
  "fatsGrams": "Number",
  "date": "Date",
  "type": "String (breakfast|lunch|dinner|snack)",
  "createdAt": "Date"
}
```

## 4. Metrics Collection
Stores body metrics over time.

```json
{
  "_id": "ObjectId",
  "userId": "ObjectId (Ref: User)",
  "weightKg": "Number",
  "bmi": "Number",
  "bodyFatPercentage": "Number",
  "date": "Date"
}
```

## Migration Strategy
1.  **Sync**: When the user logs in, push local Hive data to these collections if `updatedAt` is newer.
2.  **Auth**: Use JWT for session management.
3.  **API**: Create RESTful endpoints (`POST /api/workouts`, `GET /api/metrics`, etc.) using Express.js.
