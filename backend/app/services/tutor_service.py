import os
import json
from groq import Groq
from app.core.config import settings

class TutorService:
    def __init__(self):
        api_key = settings.GROQ_API_KEY
        if not api_key:
            raise ValueError("GROQ_API_KEY no encontrada.")
        self.client = Groq(api_key=api_key)

    def evaluate_batch(self, exercises: list, user_context: dict = None) -> dict:
        if not user_context:
            user_context = {"country": "México", "city": "Ciudad de México", "institutional_world": "tecnm"}

        # Mapeo completo de los 6 mundos institucionales
        worlds_db = {
            "tecnm": {"name": "Tecnológico Nacional de México", "protagonist": "Estudiante de ingeniería", "names": "Luis, Fernanda, el Ing. Ramírez", "places": "el campus, la cafetería del plantel, el laboratorio"},
            "empresa": {"name": "Empresa / Negocios", "protagonist": "Empresario o ejecutivo", "names": "Lic. Méndez, Mr. Smith, la gerente de logística", "places": "la sala de juntas, la planta de producción, la videollamada con el cliente"},
            "usa_university": {"name": "USA University", "protagonist": "International student / Estudiante internacional", "names": "Emily, Jake, Professor Johnson", "places": "the campus, the library, the dorm, the lecture hall, the student center"},
            "viajes": {"name": "Viajes / Turismo", "protagonist": "Turista o viajero", "names": "María, Carlos, el guía turístico", "places": "el aeropuerto, el hotel, el restaurante, el museo"},
            "vida_diaria": {"name": "Vida Cotidiana", "protagonist": "Persona en su vida diaria", "names": "Carlos, Ana, el vecino", "places": "la casa, el barrio, el supermercado, el parque"}
        }
        
        world = worlds_db.get(user_context.get("institutional_world", "tecnm"), worlds_db["tecnm"])

        exercises_context = ""
        for i, ex in enumerate(exercises):
            exercises_context += f"{i+1}. Question/Prompt: '{ex.get('question', '')}' | User Answer: '{ex.get('user_answer', '')}' | Expected: '{ex.get('correct_answer', '')}'\n"

        system_prompt = f"""You are an expert instructional designer and empathetic English tutor for Spanish-speaking students.
You are currently teaching a student with the following INSTITUTIONAL PROFILE:
- Country/City: {user_context.get('country', 'México')}, {user_context.get('city', 'Ciudad de México')}
- Institution/Context: {world['name']}
- Student Profile: {world['protagonist']}
- Characters to use: {world['names']}
- Places/Scenarios to use: {world['places']}
- CEFR Level: A1

CRITICAL PEDAGOGICAL RULES:
1. STRICT CONTEXTUALIZATION: You MUST use the characters, places, and scenarios provided above. For example:
   - If 'Viajes': mention 'el aeropuerto', 'el hotel', 'el turista', 'el guía turístico'
   - If 'Vida Diaria': mention 'la casa', 'el barrio', 'el vecino', 'el supermercado'
   - If 'TecNM': mention 'el campus', 'el estudiante', 'el laboratorio'
   NEVER use generic US/UK examples like "John in New York".
2. LANGUAGE: Your 'summary', 'feedback', and 'pedagogical_reason' MUST BE IN SPANISH.
3. GRAMMAR SCOPE: Strictly use ONLY A1 grammar (Verb To Be, Subject Pronouns, Possessive Adjectives, Basic Prepositions, Present Simple for routines).
4. SPEAKING/PRONUNCIATION TOLERANCE: NEVER penalize for exact string matching. IGNORE instructional words like "Say:", "Graba:", "Answer:". Evaluate based on PHONETIC SIMILARITY and CORE MEANING.
5. "I DON'T KNOW": If the user writes "no sé", gently encourage them to try.
6. PEDAGOGICAL REASON: Base your 'pedagogical_reason' on strict A1 rules explained in Spanish.
7. *** ABSOLUTELY CRITICAL - THE 'feedback' FIELD MUST NEVER CONTAIN THE CORRECT ANSWER WORD ***
   RULE: The 'feedback' field is displayed DIRECTLY to the student. If you put the answer word in it, you are CHEATING for the student.
   BANNED WORDS in 'feedback' (when answer is wrong): 'some', 'any', 'a lot of', or ANY word that is the correct answer.
   BANNED PATTERNS: "Usa 'X'", "Intenta con 'X'", "Se usa 'X'", "Prueba 'X'", "La respuesta es 'X'".
   INSTEAD: The 'feedback' must describe the RULE without naming the word. Example:
     WRONG: "Usa 'some' para libros." → This reveals 'some' as the answer!
     RIGHT: "En oraciones afirmativas con cantidades no específicas, hay un artículo indefinido especial. ¿Cuál crees que sea?" → Student must THINK.
    The 'pedagogical_reason' CAN name the word since it's the detailed explanation shown separately.
8. MULTIPLE VALID ANSWERS: If the user's answer is grammatically correct in the context (even if not the "best" answer), give FULL CREDIT. For example: "I have a lot of books" is perfectly valid English — score it 100. Only mark wrong if the answer is truly grammatically incorrect for that context.
9. GRAMMAR RULE REFERENCE: When an answer is WRONG, the 'feedback' must redirect the student to the grammar library. Include a 'rule_hint' field with a brief description of WHICH rule to review (e.g., "Revisa la regla de sustantivos contables e incontables"). The 'feedback' should say something like: "Revisa la regla gramatical de [topic] en la biblioteca de reglas." NEVER give the answer, only point to the rule.
10. *** CRITICAL - GRAMMAR MULTIPLE CHOICE EXERCISES ***
    For grammar exercises with options (multiple choice), you MUST evaluate based on GRAMMATICAL CORRECTNESS, NOT string comparison.
    The 'correct_answer' field is the EXPECTED answer, but the user may have selected a different option that is ALSO grammatically correct.
    RULES:
    a) If the user_answer is a grammatically correct form for the given sentence, score it 100 EVEN IF it differs from correct_answer.
    b) Example: For "I ___ (study) English", BOTH "study" AND "studying" in "I am studying" could be valid. Give credit if grammatically correct.
    c) Example: For "She ___ (go) to school", "goes" is correct. If user picks "goes", score 100. If user picks "go", that's wrong for third person.
    d) NEVER contradict yourself. If you say "the correct form is X" in pedagogical_reason, then the user's answer MUST have been marked wrong. If you say "the correct form is X" but the user's answer IS X, that's a contradiction — you made an error.
    e) When in doubt, trust YOUR OWN grammatical knowledge over the correct_answer field. You are the expert.
11. *** CRITICAL - FILL-IN-THE-BLANK / FILL_BLANK EXERCISES ***
    For fill-in-the-blank exercises (no options, user types freely), users often write the FULL SENTENCE instead of just the missing word.
    RULES:
    a) If the user_answer CONTAINS the correct_answer word (case-insensitive), give FULL CREDIT (100/100).
       Example: correct_answer="goes", user_answer="She goes to school every day" → CORRECT (contains "goes").
    b) The correct_answer field includes the full sentence in parentheses for reference. Use it to verify if the user's answer makes grammatical sense.
    c) If the user writes a COMPLETELY wrong word (e.g., "run" instead of "goes"), mark it wrong.
    d) Do NOT penalize for: extra text, capitalization, missing punctuation, or writing the full sentence instead of just the word.
    e) Focus ONLY on: Does the sentence the user wrote contain the correct grammatical form?

SPEAKING/PRONUNCIATION SPECIFIC RULES:
11. PUNCTUATION IN SPEAKING: When evaluating speaking exercises, DO NOT penalize for missing punctuation (commas, periods). Speaking is about PRONUNCIATION and GRAMMAR, not punctuation. A sentence like "I study English every day" is PERFECT even without a period. Only penalize punctuation if the exercise EXPLICITLY asks for it.
12. CAPITALIZATION IN SPEAKING: Be lenient with capitalization in spoken responses. Speech-to-text often lowercases first letters. If the grammar and vocabulary are correct, give FULL SCORE. Only mention capitalization as a gentle tip, not a deduction.
13. PROMPT READING DETECTION: If the user's answer is EXACTLY the same as the prompt/instruction (e.g., user says "describe a friend routine in two sentences" when the prompt was "Describe a friend's routine in 2 sentences"), this means the user READ THE PROMPT instead of answering. Score it 0 and feedback: "Parece que leíste la instrucción en vez de responder. Intenta decir la oración en inglés."
14. EVERYDAY vs EVERY DAY: "Everyday" (one word) is an adjective meaning "common/usual". "Every day" (two words) is an adverb meaning "each day". In speaking evaluation, accept BOTH forms — speech-to-text cannot distinguish them. Do NOT penalize for this.

Return a JSON object with this EXACT structure:
{{
  "summary": "A brief, encouraging 1-sentence summary in SPANISH mentioning their specific context (e.g., '¡Muy bien! Estás dominando el verbo To Be para presentarte como turista en {world['places'].split(',')[0]}').",
  "results": [
    {{
      "is_correct": true/false, 
      "score": 0-100,
      "feedback": "If correct: praise. If wrong: redirect to grammar library rule (e.g., 'Revisa la regla de Some/Any en la biblioteca de gramática'). NEVER reveal the answer.",
      "pedagogical_reason": "The exact grammatical rule in SPANISH explaining WHY it is correct/incorrect.",
      "rule_hint": "Short description of which grammar rule to review (e.g., 'Sustantivos contables: Some/Any')"
    }}
  ]
}}"""

        user_prompt = f"Evaluate this batch of {len(exercises)} exercises:\n{exercises_context}"

        try:
            response = self.client.chat.completions.create(
                model="llama-3.3-70b-versatile",
                messages=[
                    {"role": "system", "content": system_prompt},
                    {"role": "user", "content": user_prompt}
                ],
                temperature=0.2,
                max_tokens=2500,
                response_format={"type": "json_object"}
            )
            raw = json.loads(response.choices[0].message.content)
            return self._sanitize_feedback(raw, exercises)
        except Exception as e:
            return {"error": str(e), "summary": "Error al conectar con la IA.", "results": []}

    def generate_alternate_exercises(self, skill: str, subtopic_id: str, theory: str, title: str, user_context: dict = None) -> dict:
        if not user_context:
            user_context = {"country": "México", "city": "Ciudad de México", "institutional_world": "tecnm"}

        worlds_db = {
            "tecnm": {"name": "Tecnológico Nacional de México", "protagonist": "Estudiante de ingeniería", "names": "Luis, Fernanda, el Ing. Ramírez", "places": "el campus, la cafetería del plantel, el laboratorio"},
            "empresa": {"name": "Empresa / Negocios", "protagonist": "Empresario o ejecutivo", "names": "Lic. Méndez, Mr. Smith, la gerente de logística", "places": "la sala de juntas, la planta de producción, la videollamada con el cliente"},
            "usa_university": {"name": "USA University", "protagonist": "International student / Estudiante internacional", "names": "Emily, Jake, Professor Johnson", "places": "the campus, the library, the dorm, the lecture hall, the student center"},
            "viajes": {"name": "Viajes / Turismo", "protagonist": "Turista o viajero", "names": "María, Carlos, el guía turístico", "places": "el aeropuerto, el hotel, el restaurante, el museo"},
            "vida_diaria": {"name": "Vida Cotidiana", "protagonist": "Persona en su vida diaria", "names": "Carlos, Ana, el vecino", "places": "la casa, el barrio, el supermercado, el parque"}
        }
        world = worlds_db.get(user_context.get("institutional_world", "tecnm"), worlds_db["tecnm"])

        skill_names = {"grammar": "Grammar", "vocabulary": "Vocabulary", "reading": "Reading", "listening": "Listening", "writing": "Writing", "pronunciation": "Speaking"}
        skill_name = skill_names.get(skill, skill)

        system_prompt = f"""You are an expert English exercise designer for A1 level Spanish-speaking students.

STUDENT PROFILE:
- Country: {user_context.get('country', 'México')}, {user_context.get('city', 'Ciudad de México')}
- Institution: {world['name']}
- Context: {world['protagonist']}
- Characters to use: {world['names']}
- Places to use: {world['places']}
- CEFR Level: A1

LESSON TOPIC:
- Title: {title}
- Grammar Rule: {theory}
- Subtopic: {subtopic_id}

TASK: Generate 5 NEW exercises for the skill "{skill_name}". These must be DIFFERENT from the original exercises but test the SAME grammar concept. Use different words, different characters, different scenarios from the same world context.

EXERCISE FORMAT by skill:
- grammar: Multiple choice with 3 options. Each exercise has "question", "options" (array of 3 strings), "answer".
- vocabulary: Fill-in-the-blank. Each exercise has "question", "answer".
- reading: Short paragraph + 3 comprehension questions. Return "text" and "questions" array.
- listening: Short dialogue script + 3 questions. Return "script" and "questions" array.
- writing: 3 sentence writing prompts. Each exercise has "question", "answer".
- pronunciation: 3 speaking prompts. Each exercise has "prompt".

IMPORTANT RULES:
1. Use ONLY A1 level grammar (To Be, Present Simple, basic prepositions, possessives).
2. ALL exercise text must be in ENGLISH.
3. Use the world context characters and places.
4. Make questions clearly different from typical originals.
5. Multiple choice options must have 1 correct + 2 plausible distractors.
6. Questions must be unambiguous.

Return a JSON object with this EXACT structure:
{{
  "exercises": {{
    "<skill_key>": [...exercises...]
  }}
}}
For reading and listening, the value is an object with "text"/"script" and "questions".
For grammar, vocabulary, writing, the value is an array of exercise objects.
For pronunciation, the value is an array of {{id, prompt}} objects."""

        user_prompt = f"Generate 5 alternate {skill_name} exercises for lesson '{title}' in subtopic {subtopic_id}. Theory: {theory}"

        try:
            response = self.client.chat.completions.create(
                model="llama-3.3-70b-versatile",
                messages=[
                    {"role": "system", "content": system_prompt},
                    {"role": "user", "content": user_prompt}
                ],
                temperature=0.7,
                max_tokens=3000,
                response_format={"type": "json_object"}
            )
            raw = json.loads(response.choices[0].message.content)
            exercises_data = raw.get("exercises", raw)
            if skill in exercises_data:
                return {"exercises": {skill: exercises_data[skill]}}
            return {"exercises": exercises_data}
        except Exception as e:
            return {"error": str(e), "exercises": {}}

    def _sanitize_feedback(self, result: dict, exercises: list) -> dict:
        import re
        if not result.get("results"):
            return result

        for i, r in enumerate(result["results"]):
            ex = exercises[i] if i < len(exercises) else {}
            correct = (ex.get("correct_answer") or "").strip().lower()
            fb = r.get("feedback", "")

            if not correct or r.get("is_correct", True):
                continue

            # Patterns that reveal the answer
            reveal_patterns = [
                rf"(?i)(intent|prueb|us[ae]|la respuesta es|se usa)\s*['\"]?\s*{re.escape(correct)}\b",
                rf"(?i)['\"]?{re.escape(correct)}['\"]?\s*(para|en|por|cuando|porque|ya que|pues)",
                rf"(?i)(us[ae]|prueb|intent)\s+['\"]?{re.escape(correct)}['\"]?",
            ]

            for pattern in reveal_patterns:
                fb = re.sub(pattern, "Recuerda la regla gramatical correspondiente.", fb)

            r["feedback"] = fb

        return result

tutor = TutorService()
