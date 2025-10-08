class ExerciseModel {
  final String title;
  final String image;
  final String animationAsset;
  final String technique;
  final String mistakes;

  const ExerciseModel({
    required this.title,
    required this.image,
    required this.animationAsset,
    required this.technique,
    required this.mistakes,
  });
}

const List<ExerciseModel> defaultExercises = [
  ExerciseModel(
    title: 'Push Up',
    image: 'assets/images/push_up.png',
    animationAsset: 'https://file.garden/aDVY948XjQhuhQiE/fitness_trainer.glb',
    technique:
        'Start in a high plank position with your hands directly under your shoulders. Keep your body in a straight line from head to heels. Lower your body by bending your elbows until your chest nearly touches the floor, then push back up to the starting position.',
    mistakes:
        'Letting the hips sag or pike upward, flaring elbows out to the sides, performing partial range of motion.',
  ),
  ExerciseModel(
    title: 'Pistol',
    image: 'assets/images/pistol.png',
    animationAsset: 'https://file.garden/aDVY948XjQhuhQiE/fitness_trainer.glb',
    technique:
        'Stand on one leg with the other leg extended straight in front of you. Slowly lower into a squat while keeping your torso upright. Push through the heel of the standing leg to return to standing.',
    mistakes:
        'Leaning too far forward, losing balance, allowing the knee to collapse inward.',
  ),
  ExerciseModel(
    title: 'Burpee',
    image: 'assets/images/burpee.png',
    animationAsset: 'https://file.garden/aDVY948XjQhuhQiE/fitness_trainer.glb',
    technique:
        'Begin standing. Drop into a squat position and place your hands on the floor. Kick your feet back into a plank, perform a push-up, then jump your feet back to your hands. Explosively jump into the air with your arms overhead.',
    mistakes:
        'Skipping the push-up phase, incomplete squat depth, lack of explosive jump.',
  ),
  ExerciseModel(
    title: 'Jumping Jacks',
    image: 'assets/images/jumping_jacks.png',
    animationAsset: 'https://file.garden/aDVY948XjQhuhQiE/fitness_trainer.glb',
    technique:
        'Stand with your feet together and arms at your sides. Jump your feet out to shoulder width while raising your arms overhead, then return to the starting position.',
    mistakes:
        'Not fully extending the arms, insufficient foot separation, landing with locked knees.',
  ),
  ExerciseModel(
    title: 'Plank',
    image: 'assets/images/plank.png',
    animationAsset: 'https://file.garden/aDVY948XjQhuhQiE/fitness_trainer.glb',
    technique:
        'Assume a forearm plank position with elbows under shoulders. Keep your body in a straight line from head to heels and engage your core. Breathe steadily and hold the position.',
    mistakes:
        'Allowing the hips to sag or lift too high, craning the neck, rounding the lower back.',
  ),
  ExerciseModel(
    title: 'Back Squat',
    image: 'assets/images/back_squat.png',
    animationAsset: 'https://file.garden/aDVY948XjQhuhQiE/fitness_trainer.glb',
    technique:
        'Place the barbell across your upper back. Stand with feet shoulder-width apart. Push your hips back and bend your knees to lower until thighs are parallel to the floor. Drive through your heels to return to standing.',
    mistakes:
        'Letting the knees cave inward, lifting the heels, rounding the spine.',
  ),

  ExerciseModel(
    title: 'Box Jump',
    image: 'assets/images/box_jump.png',
    animationAsset: 'https://file.garden/aDVY948XjQhuhQiE/fitness_trainer.glb',
    technique:
        'Stand facing a sturdy plyo box with feet hip-width apart. Dip into a quarter-squat, swing your arms, and explosively jump onto the box, landing softly with both feet flat. Stand tall, then step back down one foot at a time.',
    mistakes:
        'Jumping from too far away, stiff-leg landings, letting knees cave inward, jumping down instead of stepping.',
  ),
  ExerciseModel(
    title: 'Bicycle Crunch',
    image: 'assets/images/bicycle_crunch.png',
    animationAsset: 'https://file.garden/aDVY948XjQhuhQiE/fitness_trainer.glb',
    technique:
        'Lie on your back, hands behind your head, legs lifted and knees bent 90°. Bring your right elbow toward your left knee while straightening the right leg, then switch sides in a pedaling motion, keeping shoulder blades off the floor.',
    mistakes:
        'Pulling on the neck, rushing the movement, allowing the lower back to arch off the floor.',
  ),
  ExerciseModel(
    title: 'Sumo High Pull',
    image: 'assets/images/sumo_high_pull.png',
    animationAsset: 'https://file.garden/aDVY948XjQhuhQiE/fitness_trainer.glb',
    technique:
        'With feet wide and toes out, grip a kettlebell or barbell between the legs. Drive through the heels to extend hips and knees, then pull the weight explosively to chest height, elbows high and outside. Return controlled to start.',
    mistakes:
        'Early arm pull (before hip extension), rounding the back, letting elbows drop below wrists at the top.',
  ),
  ExerciseModel(
    title: 'Snatch',
    image: 'assets/images/snatch.png',
    animationAsset: 'https://file.garden/aDVY948XjQhuhQiE/fitness_trainer.glb',
    technique:
        'Start with a wide grip on the barbell over mid-foot. Lift to mid-thigh, then violently extend hips, knees, and ankles, pulling yourself under the bar into an overhead squat. Stand up with the bar locked overhead.',
    mistakes:
        'Failing to keep bar close, pulling with arms too early, not reaching full hip extension, catching the bar forward of the body.',
  ),
];

const List<ExerciseModel> defaultDances = [
  ExerciseModel(
    title: 'CanCan',
    image: 'assets/images/cancan.png',
    animationAsset: 'https://file.garden/aDVY948XjQhuhQiE/dance_trainer.glb',
    technique:
        'Maintain a straight posture, initiate deep high kicks from the hip joint, and synchronize kicks with controlled arm movements at shoulder level.',
    mistakes:
        'Kicking too low, arching the back excessively, inconsistent rhythm, and lack of arm coordination.',
  ),
  ExerciseModel(
    title: 'Breakdance Foot',
    image: 'assets/images/breakdance_footwork.png',
    animationAsset: 'https://file.garden/aDVY948XjQhuhQiE/dance_trainer.glb',
    technique:
        'Stay low to the ground, shift weight fluidly between hands and feet, and use core engagement to execute smooth circular foot patterns.',
    mistakes:
        'Using too much arm strength instead of core, losing balance by rising too high, and jerky foot transitions.',
  ),
  ExerciseModel(
    title: 'Breakdance Uprock',
    image: 'assets/images/breakdance_uprock.png',
    animationAsset: 'https://file.garden/aDVY948XjQhuhQiE/dance_trainer.glb',
    technique:
        'Use rhythmic chest and shoulder pops while stepping side-to-side, keeping your arms loose for styling.',
    mistakes:
        'Rushing the tempo, locking the arms, and failing to sync with the beat.',
  ),
  ExerciseModel(
    title: 'House',
    image: 'assets/images/house.png',
    animationAsset: 'https://file.garden/aDVY948XjQhuhQiE/dance_trainer.glb',
    technique:
        'Perform smooth lateral foot slides, use fast heel-toe shuffles, and incorporate loose upper body isolations in a 4/4 groove.',
    mistakes:
        'Stiff upper body, neglecting rhythm accents, and irregular foot timing.',
  ),
  ExerciseModel(
    title: 'Salsa',
    image: 'assets/images/salsa.png',
    animationAsset: 'https://file.garden/aDVY948XjQhuhQiE/dance_trainer.glb',
    technique:
        'Step on the beat with forward and backward weight shifts, keep knees soft, and maintain partner frame connection.',
    mistakes:
        'Overstepping timing, straight knees causing jolts, and loose frame leading to imbalance.',
  ),
  ExerciseModel(
    title: 'Rumba',
    image: 'assets/images/rumba.png',
    animationAsset: 'https://file.garden/aDVY948XjQhuhQiE/dance_trainer.glb',
    technique:
        'Use Cuban hip motion by bending and straightening the supporting knee, step on every beat, and maintain a slow-quick-quick rhythm.',
    mistakes:
        'Rapid hip swings without knee control, stepping off beat, and upper body stiffness.',
  ),
];
