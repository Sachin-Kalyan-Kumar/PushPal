package com.pushpal.web;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import java.sql.Connection;
import java.sql.PreparedStatement;
import com.pushpal.db.DatabaseConnector;

// This is the class definition. The error "already defined" means you might have had two of these.
@WebServlet("/WorkoutPlanServlet")
public class WorkoutPlanServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    // This is the one and only doPost method.
protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        
        // --- 1. GET ALL USER DATA ---
        
        // PASTE THESE 3 NEW LINES HERE
        String userEmail = (String) request.getSession().getAttribute("email");
        String lookingForPartnerStr = request.getParameter("looking_for_partner");
        boolean isLooking = "true".equals(lookingForPartnerStr);
        // END OF NEW LINES

        String goal = request.getParameter("goal");
        String level = request.getParameter("level");
        String physiqueDetails = request.getParameter("physique_details");
        int weight = 70; // Default weight
        try {
            weight = Integer.parseInt(request.getParameter("weight"));
        } catch (NumberFormatException e) {
            e.printStackTrace();
        }

        // --- 2. THE "AI" PLAN GENERATOR ---
        StringBuilder plan = new StringBuilder();
        String timeline = "";

        // --- Nutrition Calculation ---
        // (Using a standard TDEE multiplier: ~33 kcal/kg for maintenance)
        int maintenanceCalories = weight * 33;
        int goalCalories = 0;
        int protein = (int) (weight * 2.0); // 2.0g per kg of bodyweight
        int fats = (int) (weight * 0.8);    // 0.8g per kg of bodyweight
        
        // --- Plan Logic ---
        plan.append("<h3>Your Personal Plan: ").append(level).append(" ").append(goal).append("</h3>");
        
        // Add a personal touch by acknowledging their note
        if (physiqueDetails != null && !physiqueDetails.isEmpty()) {
            plan.append("<p class='text-white-50'><em>We've taken your note into account: '").append(physiqueDetails).append("'. This plan will help you achieve that.</em></p>");
        }

        // =================================================================
        // GOAL: BODYBUILDING
        // =================================================================
        if ("Bodybuilding".equals(goal)) {
            goalCalories = maintenanceCalories + 300; // Caloric surplus for muscle gain
            timeline = "With consistent training and a caloric surplus, you can expect to gain 0.25-0.5kg of lean mass per week (for beginners). Focus on progressive overload.";
            
            if ("Beginner".equals(level)) {
                plan.append("<p><strong>Focus:</strong> Learn movement patterns and build a solid foundation. You will train 3 days/week on a full-body routine.</p>");
                plan.append("<p><strong>Progression:</strong> Add 2.5kg to your lifts *every week* you complete all sets/reps.</p>");
                plan.append("<p><strong>Rest:</strong> 90-120 seconds between sets.</p>");
                plan.append("<ul class='list-group'>");
                plan.append("<li class='list-group-item bg-dark text-white'><strong>Workout A (Day 1):</strong><br>Goblet Squats: 3 sets x 8-12 reps<br>Dumbbell Bench Press: 3 sets x 8-12 reps<br>Lat Pulldowns: 3 sets x 10-15 reps<br>Leg Curls: 2 sets x 10-15 reps<br>Plank: 3 sets x 30-60 sec hold</li>");
                plan.append("<li class='list-group-item bg-dark text-white'><strong>Workout B (Day 2 - Rest 1 Day):</strong><br>Leg Press: 3 sets x 10-15 reps<br>Dumbbell Overhead Press: 3 sets x 8-12 reps<br>Dumbbell Rows: 3 sets x 8-12 reps (each arm)<br>Bicep Curls: 2 sets x 10-15 reps<br>Tricep Pushdowns: 2 sets x 10-15 reps</li>");
                plan.append("<li class='list-group-item bg-dark text-white'><strong>Workout C (Day 3 - Rest 1 Day):</strong><br>Barbell Squats (Practice Form): 3 sets x 5 reps<br>Incline Dumbbell Press: 3 sets x 8-12 reps<br>Seated Cable Rows: 3 sets x 10-15 reps<br>Lateral Raises: 3 sets x 12-20 reps<br>Calf Raises: 3 sets x 15-20 reps</li>");
                plan.append("</ul>");

            } else if ("Intermediate".equals(level)) {
                plan.append("<p><strong>Focus:</strong> Increase training volume and intensity. You will train 4 days/week on an Upper/Lower split.</p>");
                plan.append("<p><strong>Progression:</strong> Aim to add 1 rep to each set vs. last week. Once you hit the top of the rep range, add 2.5kg.</p>");
                plan.append("<p><strong>Rest:</strong> 60-90 seconds for isolation, 2-3 minutes for compound lifts.</p>");
                plan.append("<ul class='list-group'>");
                plan.append("<li class='list-group-item bg-dark text-white'><strong>Day 1: Upper Body (Strength)</strong><br>Barbell Bench Press: 3 sets x 5-8 reps<br>Weighted Pull-Ups: 3 sets x 5-8 reps<br>Dumbbell Overhead Press: 3 sets x 6-10 reps<br>Barbell Rows: 3 sets x 6-10 reps<br>Hammer Curls: 2 sets x 8-12 reps</li>");
                plan.append("<li class='list-group-item bg-dark text-white'><strong>Day 2: Lower Body (Strength)</strong><br>Barbell Squats: 3 sets x 5-8 reps<br>Romanian Deadlifts: 3 sets x 6-10 reps<br>Leg Press: 3 sets x 8-12 reps<br>Calf Raises: 4 sets x 10-15 reps</li>");
                plan.append("<li class='list-group-item bg-dark text-white'><strong>Day 3: Upper Body (Hypertrophy)</strong><br>Incline Dumbbell Press: 3 sets x 8-12 reps<br>Lat Pulldowns: 3 sets x 10-15 reps<br>Lateral Raises: 4 sets x 12-20 reps<br>Bicep Curls (Cable): 3 sets x 10-15 reps<br>Tricep Pushdowns (Rope): 3 sets x 10-15 reps</li>");
                plan.append("<li class='list-group-item bg-dark text-white'><strong>Day 4: Lower Body (Hypertrophy)</strong><br>Leg Curls: 3 sets x 10-15 reps<br>Dumbbell Lunges: 3 sets x 8-12 reps per leg<br>Leg Extensions: 3 sets x 12-20 reps<br>Seated Calf Raises: 4 sets x 15-25 reps<br>Ab Crunches: 3 sets x 15-20 reps</li>");
                plan.append("</ul>");

            } else { // Advanced
                plan.append("<p><strong>Focus:</strong> Maximize volume and target weak points. You will train 5 days/week on a 'Push, Pull, Legs' (PPL) split.</p>");
                plan.append("<p><strong>Progression:</strong> Use a Double Progression model. Pick a rep range (e.g., 6-10). Start at 6 reps. Add reps until you can do 10 reps, then add weight and drop back to 6 reps.</p>");
                plan.append("<p><strong>Rest:</strong> 60-120 seconds, listen to your body.</p>");
                plan.append("<ul class='list-group'>");
                plan.append("<li class='list-group-item bg-dark text-white'><strong>Day 1: Push (Chest/Shoulders/Tris)</strong><br>Barbell Bench Press: 4 sets x 6-10 reps<br>Incline Dumbbell Press: 3 sets x 8-12 reps<br>Overhead Press: 3 sets x 6-10 reps<br>Lateral Raises: 5 sets x 12-20 reps<br>Tricep Pushdowns: 4 sets x 10-15 reps</li>");
                plan.append("<li class='list-group-item bg-dark text-white'><strong>Day 2: Pull (Back/Biceps)</strong><br>Deadlifts: 3 sets x 4-6 reps<br>Weighted Pull-Ups: 4 sets x 6-10 reps<br>Barbell Rows: 3 sets x 8-12 reps<br>Face Pulls: 3 sets x 15-20 reps<br>Barbell Curls: 4 sets x 8-12 reps</li>");
                plan.append("<li class='list-group-item bg-dark text-white'><strong>Day 3: Legs</strong><br>Barbell Squats: 4 sets x 6-10 reps<br>Romanian Deadlifts: 3 sets x 8-12 reps<br>Leg Press: 3 sets x 10-15 reps<br>Leg Curls: 3 sets x 10-15 reps<br>Calf Raises: 5 sets x 10-20 reps</li>");
                plan.append("<li class='list-group-item bg-dark text-white'><strong>Day 4: Push (Volume)</strong><br>Dumbbell Bench Press: 4 sets x 8-12 reps<br>Machine Chest Press: 3 sets x 10-15 reps<br>Machine Shoulder Press: 3 sets x 10-15 reps<br>Lateral Raises: 5 sets x 12-20 reps<br>Overhead Tricep Ext: 4 sets x 10-15 reps</li>");
                plan.append("<li class='list-group-item bg-dark text-white'><strong>Day 5: Pull (Volume)</strong><br>Lat Pulldowns: 4 sets x 10-15 reps<br>Seated Cable Rows: 4 sets x 10-15 reps<br>Dumbbell Rows: 3 sets x 8-12 reps<br>Rear Delt Flyes: 3 sets x 15-20 reps<br>Dumbbell Curls: 4 sets x 10-15 reps</li>");
                plan.append("</ul>");
            }
        
        // =================================================================
        // GOAL: POWERLIFTING
        // =================================================================
        } else if ("Powerlifting".equals(goal)) {
            goalCalories = maintenanceCalories + 200; // Slight surplus for strength and recovery
            timeline = "Your focus is pure strength. You will see measurable increases on your main lifts within the first 4-8 weeks.";

            if ("Beginner".equals(level)) {
                plan.append("<p><strong>Focus:</strong> Master the Squat, Bench, and Deadlift. You will train 3 days/week on a simple linear progression.</p>");
                plan.append("<p><strong>Progression:</strong> Add 2.5kg to your Squat/Bench and 5kg to your Deadlift *every workout* you complete all sets/reps. This is your main goal.</p>");
                plan.append("<p><strong>Rest:</strong> 3-5 minutes between main lifts. 1-2 minutes for accessories.</p>");
                plan.append("<ul class='list-group'>");
                plan.append("<li class='list-group-item bg-dark text-white'><strong>Workout A (Day 1):</strong><br>Squats: 3 sets x 5 reps<br>Bench Press: 3 sets x 5 reps<br>Barbell Rows: 3 sets x 5 reps</li>");
                plan.append("<li class='list-group-item bg-dark text-white'><strong>Workout B (Day 2 - Rest 1 Day):</strong><br>Squats: 3 sets x 5 reps<br>Overhead Press: 3 sets x 5 reps<br>Deadlifts: 1 set x 5 reps</li>");
                plan.append("<li class='list-group-item bg-dark text-white'><strong>Workout C (Day 3 - Rest 1 Day):</strong><br>Squats: 3 sets x 5 reps<br>Bench Press: 3 sets x 5 reps<br>Pull-Ups: 3 sets to failure (or Lat Pulldowns 3x8)</li>");
                plan.append("</ul>");
            
            } else { // Intermediate / Advanced
                plan.append("<p><strong>Focus:</strong> Increase load and manage fatigue. This 4-day plan (based on a 5/3/1 template) uses sub-maximal weights to build consistent strength.</p>");
                plan.append("<p><strong>Progression:</strong> You will work in 4-week cycles, increasing your 'Training Max' by 2.5kg (Upper) or 5kg (Lower) each cycle.</p>");
                plan.append("<p><strong>Rest:</strong> 3-5 minutes for main lifts, 1-2 for accessories.</p>");
                plan.append("<ul class='list-group'>");
                plan.append("<li class='list-group-item bg-dark text-white'><strong>Day 1: Squat Focus</strong><br>Squat: 1 set x 5 (Warmup), 1x5@65%, 1x5@75%, 1x5+@85% (As Many Reps As Possible)<br>Bench Press: 5 sets x 10 reps @ 50% (Volume)<br>Accessory: Leg Press: 3x10, Ab Wheel: 3x10</li>");
                plan.append("<li class='list-group-item bg-dark text-white'><strong>Day 2: Bench Focus</strong><br>Bench Press: 1 set x 5 (Warmup), 1x5@65%, 1x5@75%, 1x5+@85% (AMRAP)<br>Squat: 5 sets x 10 reps @ 50% (Volume)<br>Accessory: Dumbbell Press: 3x10, Tricep Pushdowns: 3x10</li>");
                plan.append("<li class='list-group-item bg-dark text-white'><strong>Day 3: Deadlift Focus</strong><br>Deadlift: 1 set x 5 (Warmup), 1x5@65%, 1x5@75%, 1x5+@85% (AMRAP)<br>Overhead Press: 5 sets x 10 reps @ 50% (Volume)<br>Accessory: Lat Pulldowns: 3x10, Leg Curls: 3x10</li>");
                plan.append("<li class='list-group-item bg-dark text-white'><strong>Day 4: Overhead Press Focus</strong><br>Overhead Press: 1 set x 5 (Warmup), 1x5@65%, 1x5@75%, 1x5+@85% (AMRAP)<br>Deadlift: 5 sets x 5 reps @ 50% (Speed/Form)<br>Accessory: Dumbbell Rows: 3x10, Bicep Curls: 3x10</li>");
                plan.append("</ul>");
            }
            
        // =================================================================
        // GOAL: GENERAL FITNESS
        // =================================================================
        } else {
            goalCalories = maintenanceCalories; // Maintenance calories for recomposition
            timeline = "You will feel more energetic in 1-2 weeks. Focus on consistency. You'll improve strength and endurance noticeably in 4-6 weeks.";
            plan.append("<p><strong>Focus:</strong> Build a strong, healthy body. This 3-day full-body routine balances strength and cardiovascular health.</p>");
            plan.append("<p><strong>Progression:</strong> Try to add one more rep or a small amount of weight (1.25-2.5kg) to your lifts each week.</p>");
            plan.append("<p><strong>Rest:</strong> 60-90 seconds between sets.</p>");
            plan.append("<ul class='list-group'>");
            plan.append("<li class='list-group-item bg-dark text-white'><strong>Workout A (Day 1):</strong><br>Goblet Squats: 3 sets x 10-15 reps<br>Push-Ups (or Knee Push-Ups): 3 sets to failure<br>Dumbbell Rows: 3 sets x 10-12 reps (each arm)<br>Plank: 3 sets x 45-90 sec hold</li>");
            plan.append("<li class='list-group-item bg-dark text-white'><strong>Workout B (Day 2 - Rest 1 Day):</strong><br>Dumbbell Lunges: 3 sets x 8-12 reps per leg<br>Overhead Press (Dumbbell): 3 sets x 10-15 reps<br>Lat Pulldowns: 3 sets x 10-15 reps<br>Bicep Curls: 3 sets x 10-15 reps<br>15 min HIIT Cardio (Treadmill or Bike)</li>");
            plan.append("<li class='list-group-item bg-dark text-white'><strong>Workout C (Day 3 - Rest 1 Day):</strong><br>Leg Press: 3 sets x 12-15 reps<br>Incline Dumbbell Press: 3 sets x 10-12 reps<br>Seated Cable Rows: 3 sets x 10-12 reps<br>Tricep Pushdowns: 3 sets x 10-15 reps<br>20 min Steady-State Cardio (Treadmill or Bike)</li>");
            plan.append("</ul>");
        }
        
        // --- 3. NUTRITION & RECOVERY (FINAL) ---
        // Calculate remaining calories for carbs
        int proteinCalories = protein * 4;
        int fatCalories = fats * 9;
        int carbCalories = goalCalories - proteinCalories - fatCalories;
        int carbs = carbCalories / 4;
        
        plan.append("<h4 class='mt-4'>Personalized Nutrition & Recovery</h4>");
        plan.append("<p>Based on your weight of <strong>").append(weight).append(" kg</strong> and goal of <strong>").append(goal).append("</strong>, here are your daily targets:</p>");
        plan.append("<ul class='list-group'>");
        plan.append("<li class='list-group-item bg-dark text-white'><strong>Total Calories:</strong> ").append(goalCalories).append(" kcal</li>");
        plan.append("<li class='list-group-item bg-dark text-white'><strong>Protein (Critical):</strong> ").append(protein).append(" g</li>");
        plan.append("<li class='list-group-item bg-dark text-white'><strong>Fats:</strong> ").append(fats).append(" g</li>");
        plan.append("<li class='list-group-item bg-dark text-white'><strong>Carbohydrates:</strong> ").append(carbs).append(" g</li>");
        plan.append("</ul>");
        plan.append("<p class='text-white-50 mt-3'><strong>Advice:</strong> Aim for 7-9 hours of sleep. This is non-negotiable for recovery and growth. Drink 3-4 liters of water per day.</p>");

// --- 4. STORE AND REDIRECT ---
        
        // PASTE THIS NEW BLOCK HERE
        try (Connection conn = DatabaseConnector.getConnection()) {
            String sql = "UPDATE users SET fitness_goal = ?, looking_for_partner = ? WHERE email = ?";
            PreparedStatement pstmt = conn.prepareStatement(sql);
            pstmt.setString(1, goal);
            pstmt.setBoolean(2, isLooking);
            pstmt.setString(3, userEmail);
            pstmt.executeUpdate();
        } catch (Exception e) {
            e.printStackTrace();
        }
        // END OF NEW BLOCK
        
        HttpSession session = request.getSession();
        session.setAttribute("workoutPlan", plan.toString()); 
        session.setAttribute("workoutTimeline", timeline);

        response.sendRedirect("dashboard.jsp");
    }
}