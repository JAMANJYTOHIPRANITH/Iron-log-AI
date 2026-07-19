# 🏋️ IronLog AI

## Master Architecture Document

Version: 1.0

Author:
Pranith 

---

# Vision

IronLog AI is not just another fitness tracking application.

The goal is to build the smartest offline-first AI fitness companion that helps users improve their physique, strength, nutrition and consistency while keeping complete ownership of their personal data.

Unlike traditional fitness apps, IronLog AI focuses on:

• Real workout tracking
• Scientific progression
• Personal records
• AI-based insights
• Long-term analytics
• Beautiful user experience
• Complete offline support
• Honest and immutable workout history

---

# Core Philosophy

Every feature added to IronLog AI must satisfy these principles.

1. Offline First

The application should work without internet.

Users own their data.

Internet features are optional.

---

2. User First

Never design for developers.

Always design for the user experience.

---

3. Performance

Animations should feel smooth.

Database operations should be fast.

The application should launch quickly.

---

4. Modular Architecture

Every feature should be independent.

Workout should not directly depend on Diet.

Diet should not directly depend on Progress.

Everything communicates through clean architecture.

---

5. Data Integrity

Workout history should never silently change.

Corrections must leave an audit trail.

Personal records must always remain trustworthy.

---

6. Beautiful Design

Dark premium theme.

Gold accents.

Minimal UI.

Zero clutter.

Every screen should feel premium.

---

7. Every feature must answer one question

Does this help the user become more consistent 

---

# Project Structure

IronLog AI follows a feature-first architecture.

The goal is to make every feature independent, scalable and easy to maintain.

```
lib
│
├── app
│   ├── constants
│   ├── theme
│   ├── routes
│   └── app.dart
│
├── core
│   ├── database
│   ├── services
│   ├── utils
│   └── extensions
│
├── features
│   ├── workout
│   ├── diet
│   ├── dashboard
│   ├── progress
│   ├── profile
│   ├── streak
│   ├── personal_records
│   └── settings
│
├── shared
│   ├── widgets
│   ├── models
│   └── components
│
└── main.dart
```

---

## Folder Responsibilities

### app

Contains global application configuration.

Examples:

- Theme
- Colors
- Typography
- Routes
- Application initialization

---

### core

Contains services shared by the whole application.

Examples:

- SQLite database
- AI Engine
- Notification service
- Backup service
- Utilities

---

### features

Every major feature lives inside its own folder.

Each feature owns its:

- Data
- Business Logic
- UI

No feature should directly depend on another feature.

---

### shared

Contains reusable components.

Examples:

- Dashboard cards
- Buttons
- Dialogs
- App bars
- Loading widgets

Nothing in shared should contain feature-specific logic.

---

# Feature Structure

Every feature follows the same architecture.

```
feature
│
├── data
│   ├── datasource
│   ├── models
│   └── repository
│
├── domain
│
└── presentation
    ├── pages
    ├── widgets
    └── controllers
```

This consistency allows every feature to be developed independently.


---

# Data Architecture

IronLog AI stores information using hierarchical models.

```
Workout
│
├── Exercises
│      │
│      ├── Sets
│      │
│      └── Notes
│
├── Status
├── Duration
├── Date
└── Muscle Group
```

The relationship is:

Workout

↓

Exercise

↓

Exercise Set

This structure allows:

- Accurate workout history
- Progressive overload
- Weekly volume calculation
- Personal Records
- AI analysis
- Exercise history

---

# Workout States

Every workout follows the same lifecycle.

```
Started

↓

In Progress

↓

Finished

↓

Locked

↓

Correction Request

↓

Correction History
```

A workout becomes read-only after it is locked.

Corrections never overwrite history.

Every correction creates an audit trail.

This guarantees trustworthy analytics.

---

# Database Architecture

IronLog AI is an offline-first application.

SQLite is the primary database.

The database is designed around relationships instead of duplicated data.

---

## Tables

Workout

Exercise

ExerciseSet

Meal

Food

WaterLog

WeightLog

PersonalRecord

WorkoutTemplate

WorkoutTemplateExercise

Streak

UserProfile

Settings

CorrectionHistory

---

## Relationship Diagram

User
│
├── Workouts
│      │
│      ├── Exercises
│      │       │
│      │       └── Exercise Sets
│      │
│      └── Correction History
│
├── Meals
│
├── Water Logs
│
├── Weight Logs
│
├── Personal Records
│
└── Workout Templates

## Workout table 
Workout

id

date

startTime

endTime

duration

muscleGroup

status

notes

createdAt

updatedAt
---
Start Time

and

End Time

instead of only duration.

Why?

Because later we can calculate:

Average workout length
Best training time
Morning vs Evening performance
AI recommendations

without changing the database.

## Exercise table 
Exercise

id

workoutId

exerciseName

orderIndex

notes

---
There is no weight.

There is no reps.

Those belong to sets.

## Exercise set Table 
ExerciseSet

id

exerciseId

setNumber

weight

reps

restSeconds

completed

rpe

tempo

notes


## Personal Record Table 
PersonalRecord

id

exerciseName

weight

reps

estimated1RM

videoPath

achievedDate

workoutId

## Streak Table 
Streak

currentStreak

longestStreak

pauseDaysRemaining

lastWorkoutDate

lastUpdated

## Water table 
WaterLog

date

amount

goal

completed

## Weight Table 
WeightLog

date

weight

bodyFat

muscleMass

notes

## Meal Table 
Meal

id

date

mealType

notes

## Food Table
Food

mealId

foodName

protein

carbs

fat

calories

quantity

---

# Exercise Library & Flexible Workout Builder

## Philosophy

IronLog AI does not force users into a specific workout split.

Every athlete trains differently.

Some follow:

- Push / Pull / Legs

Others prefer:

- Chest
- Back
- Legs
- Shoulders
- Arms

Others may train:

- Upper / Lower
- Full Body
- Strength Programs
- Powerlifting
- Bodybuilding
- Functional Fitness

IronLog AI adapts to the user's training style instead of forcing one.

---

# Workout Builder Flow

```
Dashboard

↓

New Workout

↓

Select Workout Label

↓

Recommended Exercise Library

↓

Select Exercises

↓

Start Workout

↓

Record Sets

↓

Finish Workout

↓

Workout Locked

↓

Analytics Updated
```

---

# Workout Labels

Workout labels are only used to organize workouts.

They never restrict the user.

Default labels include:

- Chest
- Back
- Legs
- Shoulders
- Arms
- Push
- Pull
- Upper Body
- Lower Body
- Full Body
- Cardio
- Core
- Mobility
- Custom

Users can create unlimited custom workout labels.

Example:

"Power Day"

"Competition Prep"

"Week A"

"Explosive Training"

---

# Exercise Library

IronLog AI maintains an exercise library.

Every exercise belongs to one or more muscle groups.

Example

```
Chest

├── Bench Press
├── Incline Bench Press
├── Decline Bench Press
├── Dumbbell Press
├── Machine Press
├── Cable Fly
├── Pec Deck
├── Dips

Back

├── Deadlift
├── Pull Up
├── Chin Up
├── Lat Pulldown
├── Barbell Row
├── Seated Cable Row
├── T-Bar Row
├── Hammer Row

Legs

├── Squat
├── Leg Press
├── Romanian Deadlift
├── Leg Curl
├── Leg Extension
├── Walking Lunges
├── Bulgarian Split Squat
├── Standing Calf Raise

Shoulders

├── Overhead Press
├── Dumbbell Shoulder Press
├── Lateral Raise
├── Front Raise
├── Rear Delt Fly
├── Face Pull

Arms

Biceps
├── Barbell Curl
├── Dumbbell Curl
├── Hammer Curl
├── Preacher Curl

Triceps
├── Pushdown
├── Skull Crusher
├── Overhead Extension
├── Close Grip Bench Press
```

---

# Smart Exercise Suggestions

After selecting a workout label, IronLog AI automatically filters the exercise library.

Example

Workout Label

Chest

↓

Recommended Exercises

✓ Bench Press

✓ Incline Bench Press

✓ Machine Press

✓ Cable Fly

✓ Pec Deck

✓ Dips

The user selects only the exercises performed during the workout.

---

# Custom Exercises

Users can create their own exercises.

Each custom exercise stores:

- Exercise Name
- Primary Muscle
- Secondary Muscle
- Equipment
- Exercise Type
- Notes
- Personal Instructions

Example

Iso Lateral Chest Press

Primary Muscle

Chest

Equipment

Machine

Instructions

Pause one second at the bottom.

---

# Exercise History

Every exercise stores its complete history.

Example

Bench Press

Last Workout

72.5 kg × 8

Best Set

100 kg × 3

Best Volume

3,250 kg

Last Performed

5 Days Ago

This information is displayed while logging workouts.

---

# Smart Recommendations

IronLog AI recommends the next working weight using previous performance.

Example

Previous Workout

72.5 kg × 8

Suggested Target

75 kg × 8

Recommendations are only suggestions.

Users always have full control.

---

# Future AI Integration

The Exercise Library will power future AI features.

Examples

• Detect neglected muscle groups

• Recommend exercise variations

• Suggest progressive overload

• Recommend deload weeks

• Identify training imbalance

• Detect overtraining patterns

• Generate personalized workout plans

The AI Coach will use historical exercise data instead of generic fitness advice.

---

# Design Principles

The workout builder must always be:

- Fast
- Flexible
- Beginner Friendly
- Advanced User Friendly
- Customizable
- Offline First

The application adapts to the user.

The user should never have to adapt to the application.

---

# Workout Engine

The Workout Engine is the core of IronLog AI.

Its responsibility is to provide a fast, reliable and flexible workout tracking experience while maintaining complete data integrity.

Every workout follows a structured lifecycle from creation to permanent storage.

The Workout Engine is designed to support beginners, advanced lifters, powerlifters, bodybuilders and custom training styles without forcing any specific workout split.

---

# Workout Creation Flow

```
Dashboard

↓

New Workout

↓

Select Workout Label

↓

Recommended Exercise Library

↓

Select Exercises

↓

Review Workout

↓

Start Workout
```

Every step can be customized by the user.

No predefined workout split is mandatory.

---

# Step 1 – New Workout

The user starts a workout by pressing the **New Workout** button from the Dashboard.

At this point a Workout object is created with the status:

Draft

No workout statistics are calculated until the workout officially starts.

---

# Step 2 – Select Workout Label

Workout labels organize workouts.

Labels never restrict the exercises that can be added.

Default labels include:

• Chest

• Back

• Legs

• Shoulders

• Arms

• Push

• Pull

• Upper Body

• Lower Body

• Full Body

• Cardio

• Core

• Mobility

• Custom

Users can create unlimited custom workout labels.

Examples

Power Day

Hypertrophy

Competition Prep

Week A

Deload

The selected label is only used for organization, analytics and recommendations.

---

# Step 3 – Exercise Recommendations

After selecting a workout label, IronLog AI filters the Exercise Library.

Example

Workout Label

Chest

↓

Recommended Exercises

Bench Press

Incline Bench Press

Machine Press

Cable Fly

Pec Deck

Dips

Users may select one or more exercises.

Users may also ignore the recommendations.

IronLog AI never forces exercise selection.

---

# Step 4 – Exercise Selection

Users may:

• Select recommended exercises

• Search the exercise library

• Browse by muscle group

• Create a custom exercise

• Duplicate an exercise

• Reorder exercises before starting

There is no limit to the number of exercises in a workout.

---

# Step 5 – Review Workout

Before the workout starts, users can review:

Workout Label

Exercise Order

Selected Exercises

Estimated Workout Duration (Future Feature)

The workout can still be edited freely during this stage.

No workout statistics are calculated yet.

---

# Step 6 – Start Workout

Pressing "Start Workout" changes the workout status from:

Draft

↓

Started

The following information is recorded automatically:

Start Time

Workout Date

Workout Label

Exercise Order

Workout ID

At this point the workout becomes an active workout session.

The Workout Timer begins automatically.