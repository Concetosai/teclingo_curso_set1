-- ==========================================
-- TABLA: VARIANTES DE CONTENIDO POR MUNDO
-- TECLINGO AI - Contenido Dinámico
-- ==========================================

-- FIX RLS: Deshabilitar Row-Level Security para esta tabla
ALTER TABLE lesson_content_variants DISABLE ROW LEVEL SECURITY;
-- Eliminar políticas RLS existentes
DO $$ BEGIN
  DROP POLICY IF EXISTS "Allow all" ON lesson_content_variants;
EXCEPTION WHEN others THEN NULL;
END $$;
DO $$ BEGIN
  DROP POLICY IF EXISTS "lesson_content_variants_policy" ON lesson_content_variants;
EXCEPTION WHEN others THEN NULL;
END $$;

-- Limpiar datos existentes para evitar duplicados
DELETE FROM lesson_content_variants WHERE world_type IN ('viajes', 'vida_diaria');

-- Crear tabla (si no existe)
CREATE TABLE IF NOT EXISTS lesson_content_variants (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  lesson_id INT NOT NULL,
  world_type TEXT NOT NULL,
  title TEXT NOT NULL,
  mcer_goal TEXT,
  theory TEXT,
  exercises JSONB NOT NULL,
  UNIQUE(lesson_id, world_type)
);

-- ==========================================
-- MUNDO: VIAJES (TRAVEL) - LECCIONES 1-10
-- ==========================================

-- LECCIÓN 1: Viajes - Introducciones
INSERT INTO lesson_content_variants (lesson_id, world_type, title, mcer_goal, theory, exercises)
VALUES (1, 'viajes', 'Travel Introductions', 'Introduce yourself as a tourist using To Be',
'Use I am, You are, He/She is. Vocabulary: tourist, passport, hotel, airport, traveler.',
$$
{
  "grammar": [
    {"id": "G1-V-01", "type": "multiple_choice", "question": "I ___ a tourist from Mexico.", "options": ["am", "is", "are"], "answer": "am"},
    {"id": "G1-V-02", "type": "multiple_choice", "question": "The hotel ___ near the airport.", "options": ["am", "is", "are"], "answer": "is"},
    {"id": "G1-V-03", "type": "multiple_choice", "question": "We ___ at Cancun airport.", "options": ["am", "is", "are"], "answer": "are"},
    {"id": "G1-V-04", "type": "unscramble", "words": ["am", "I", "a", "tourist"], "answer": "I am a tourist"}
  ],
  "vocabulary": [
    {"id": "V1-V-01", "question": "Documento para viajar internacionalmente.", "answer": "passport"},
    {"id": "V1-V-02", "question": "Lugar donde te hospedas.", "answer": "hotel"},
    {"id": "V1-V-03", "question": "Persona que visita un lugar.", "answer": "tourist"},
    {"id": "V1-V-04", "question": "Lugar donde abordan los aviones.", "answer": "airport"}
  ],
  "reading": {
    "text": "Hello! I am María. I am a tourist from Mexico. I am at the hotel in New York. This is my passport. It is blue. My flight is tomorrow. I am excited!",
    "questions": [
      {"id": "R1-V-01", "question": "Where is María from?", "options": ["USA", "Mexico", "Canada"], "answer": "Mexico"},
      {"id": "R1-V-02", "question": "What color is her passport?", "options": ["Blue", "Red", "Green"], "answer": "Blue"}
    ]
  },
  "listening": {
    "script": "A: Hello! Are you a tourist? B: Yes, I am. I am from Mexico. A: Welcome to New York! B: Thank you!",
    "questions": [
      {"id": "L1-V-01", "question": "Where is the tourist from?", "options": ["Mexico", "Spain", "Argentina"], "answer": "Mexico"}
    ]
  },
  "speaking": [
    {"id": "S1-V-01", "prompt": "Introduce yourself: Say 'I am a tourist from Mexico.'"}
  ],
  "writing": [
    {"id": "W1-V-01", "type": "unscramble", "words": ["am", "I", "tourist", "a"], "answer": "I am a tourist"}
  ],
  "pronunciation": [
    {"id": "P1-V-01", "phrase": "I am a tourist.", "focus": "Linking: 'I am a' sounds like 'I-yam-a'"}
  ]
}
$$::jsonb);

-- LECCIÓN 2: Viajes - Preguntas y Negativos
INSERT INTO lesson_content_variants (lesson_id, world_type, title, mcer_goal, theory, exercises)
VALUES (2, 'viajes', 'Travel Questions & Negatives', 'Ask questions and make negatives about travel',
'Use isn''t, aren''t. Questions: Is this...? Are you...? Vocabulary: luggage, gate, ticket, lost.',
$$
{
  "grammar": [
    {"id": "G2-V-01", "type": "multiple_choice", "question": "Is this your luggage? No, it ___.", "options": ["is", "isn't", "aren't"], "answer": "isn't"},
    {"id": "G2-V-02", "type": "multiple_choice", "question": "___ you lost?", "options": ["Is", "Am", "Are"], "answer": "Are"},
    {"id": "G2-V-03", "type": "multiple_choice", "question": "Is the gate open? No, it ___.", "options": ["is", "isn't", "aren't"], "answer": "isn't"},
    {"id": "G2-V-04", "type": "unscramble", "words": ["isn't", "This", "my", "passport"], "answer": "This isn't my passport"}
  ],
  "vocabulary": [
    {"id": "V2-V-01", "question": "Maleta o bolso de viaje.", "answer": "luggage"},
    {"id": "V2-V-02", "question": "Lugar de abordaje en aeropuerto.", "answer": "gate"},
    {"id": "V2-V-03", "question": "Sin encontrar el camino.", "answer": "lost"},
    {"id": "V2-V-04", "question": "Permiso para abordar un avión.", "answer": "boarding pass"}
  ],
  "reading": {
    "text": "A: Excuse me, is this the gate to Cancun? B: No, it isn't. It's the gate to Monterrey. A: Where is the gate to Cancun? B: It's near the restaurant.",
    "questions": [
      {"id": "R2-V-01", "question": "Where does the passenger want to go?", "options": ["Monterrey", "Cancun", "Mexico City"], "answer": "Cancun"}
    ]
  },
  "listening": {
    "script": "A: Is this your suitcase? B: No, it isn't. My suitcase is black. A: Are you lost? B: Yes, I am.",
    "questions": [
      {"id": "L2-V-01", "question": "Is the suitcase his?", "options": ["Yes", "No"], "answer": "No"}
    ]
  },
  "speaking": [
    {"id": "S2-V-01", "prompt": "Answer: 'Are you a tourist?' (Say: Yes, I am / No, I'm not)"}
  ],
  "writing": [
    {"id": "W2-V-01", "type": "unscramble", "words": ["isn't", "This", "my", "passport"], "answer": "This isn't my passport"}
  ],
  "pronunciation": [
    {"id": "P2-V-01", "phrase": "It isn't here.", "focus": "Contraction: 'isn't' sounds like 'ih-znt'"}
  ]
}
$$::jsonb);

-- LECCIÓN 3: Viajes - Preguntas Wh
INSERT INTO lesson_content_variants (lesson_id, world_type, title, mcer_goal, theory, exercises)
VALUES (3, 'viajes', 'Wh- Questions at Airport', 'Ask for information at the airport using Wh- questions',
'Use Where, What, How much, How many. Vocabulary: flight, departure, arrival, customs.',
$$
{
  "grammar": [
    {"id": "G3-V-01", "type": "multiple_choice", "question": "___ is the gate to Cancun?", "options": ["What", "Where", "How"], "answer": "Where"},
    {"id": "G3-V-02", "type": "multiple_choice", "question": "___ time is the flight?", "options": ["Where", "What", "How"], "answer": "What"},
    {"id": "G3-V-03", "type": "multiple_choice", "question": "___ much is the ticket?", "options": ["How", "What", "Where"], "answer": "How"},
    {"id": "G3-V-04", "type": "unscramble", "words": ["is", "Where", "the", "gate"], "answer": "Where is the gate"}
  ],
  "vocabulary": [
    {"id": "V3-V-01", "question": "Viaje en avión de un lugar a otro.", "answer": "flight"},
    {"id": "V3-V-02", "question": "Cuándo sale el avión.", "answer": "departure"},
    {"id": "V3-V-03", "question": "Cuándo llega el avión.", "answer": "arrival"},
    {"id": "V3-V-04", "question": "Control de aduanas en aeropuerto.", "answer": "customs"}
  ],
  "reading": {
    "text": "Excuse me, where is the departure gate? It is on the second floor. What time is the flight? The flight is at 3 PM. How much is the ticket? The ticket is 500 dollars.",
    "questions": [
      {"id": "R3-V-01", "question": "Where is the departure gate?", "options": ["First floor", "Second floor", "Third floor"], "answer": "Second floor"},
      {"id": "R3-V-02", "question": "What time is the flight?", "options": ["2 PM", "3 PM", "4 PM"], "answer": "3 PM"}
    ]
  },
  "listening": {
    "script": "A: Where is the customs? B: It is near the exit. A: How much luggage can I bring? B: You can bring two suitcases.",
    "questions": [
      {"id": "L3-V-01", "question": "Where is customs?", "options": ["Near the entrance", "Near the exit", "On the second floor"], "answer": "Near the exit"}
    ]
  },
  "speaking": [
    {"id": "S3-V-01", "prompt": "Ask: 'Where is the gate to Cancun?'"}
  ],
  "writing": [
    {"id": "W3-V-01", "type": "unscramble", "words": ["much", "How", "is", "the", "ticket"], "answer": "How much is the ticket"}
  ],
  "pronunciation": [
    {"id": "P3-V-01", "phrase": "Where is the gate?", "focus": "Intonation rises at the end of Wh- questions"}
  ]
}
$$::jsonb);

-- LECCIÓN 4: Viajes - Describir Destinos
INSERT INTO lesson_content_variants (lesson_id, world_type, title, mcer_goal, theory, exercises)
VALUES (4, 'viajes', 'Describing Destinations', 'Describe travel destinations using It is/They are',
'Use It is + adjective. They are + adjective. Vocabulary: beautiful, expensive, cheap, luxurious.',
$$
{
  "grammar": [
    {"id": "G4-V-01", "type": "multiple_choice", "question": "The airport ___ very big.", "options": ["am", "is", "are"], "answer": "is"},
    {"id": "G4-V-02", "type": "multiple_choice", "question": "The hotels ___ expensive.", "options": ["am", "is", "are"], "answer": "are"},
    {"id": "G4-V-03", "type": "multiple_choice", "question": "The beach ___ beautiful.", "options": ["am", "is", "are"], "answer": "is"},
    {"id": "G4-V-04", "type": "unscramble", "words": ["is", "The", "hotel", "luxurious"], "answer": "The hotel is luxurious"}
  ],
  "vocabulary": [
    {"id": "V4-V-01", "question": "Agradable a la vista.", "answer": "beautiful"},
    {"id": "V4-V-02", "question": "Cuesta mucho dinero.", "answer": "expensive"},
    {"id": "V4-V-03", "question": "Cuesta poco dinero.", "answer": "cheap"},
    {"id": "V4-V-04", "question": "De alta calidad y lujo.", "answer": "luxurious"}
  ],
  "reading": {
    "text": "Cancun is a beautiful city. The hotels are luxurious. The beaches are white and clean. The restaurants are expensive but the food is delicious. I love Cancun!",
    "questions": [
      {"id": "R4-V-01", "question": "Are the hotels cheap?", "options": ["Yes", "No"], "answer": "No"},
      {"id": "R4-V-02", "question": "Are the beaches beautiful?", "options": ["Yes", "No"], "answer": "Yes"}
    ]
  },
  "listening": {
    "script": "A: Is Cancun expensive? B: Yes, the hotels are expensive. A: Are the beaches beautiful? B: Yes, they are very beautiful.",
    "questions": [
      {"id": "L4-V-01", "question": "Are the hotels expensive?", "options": ["Yes", "No"], "answer": "Yes"}
    ]
  },
  "speaking": [
    {"id": "S4-V-01", "prompt": "Describe a place: Say 'The hotel is luxurious.'"}
  ],
  "writing": [
    {"id": "W4-V-01", "type": "unscramble", "words": ["are", "The", "beaches", "beautiful"], "answer": "The beaches are beautiful"}
  ],
  "pronunciation": [
    {"id": "P4-V-01", "phrase": "The hotel is luxurious.", "focus": "Stress on 'luxurious': loo-ZHUR-ee-us"}
  ]
}
$$::jsonb);

-- LECCIÓN 5: Viajes - Rutinas de Viaje
INSERT INTO lesson_content_variants (lesson_id, world_type, title, mcer_goal, theory, exercises)
VALUES (5, 'viajes', 'Travel Routines', 'Talk about daily routines while traveling using Present Simple',
'Use I/You/We/They + verb. He/She/It + verb+s. Vocabulary: wake up, eat, visit, return.',
$$
{
  "grammar": [
    {"id": "G5-V-01", "type": "multiple_choice", "question": "I ___ (wake up) at 6 AM.", "options": ["wake up", "wakes up", "waking up"], "answer": "wake up"},
    {"id": "G5-V-02", "type": "multiple_choice", "question": "The tour ___ (start) at 9 AM.", "options": ["start", "starts", "starting"], "answer": "starts"},
    {"id": "G5-V-03", "type": "multiple_choice", "question": "We ___ (visit) museums every day.", "options": ["visit", "visits", "visiting"], "answer": "visit"},
    {"id": "G5-V-04", "type": "unscramble", "words": ["I", "eat", "at", "hotel", "the"], "answer": "I eat at the hotel"}
  ],
  "vocabulary": [
    {"id": "V5-V-01", "question": "Levantarse de la cama.", "answer": "wake up"},
    {"id": "V5-V-02", "question": "Ir a ver un lugar.", "answer": "visit"},
    {"id": "V5-V-03", "question": "Regresar a un lugar.", "answer": "return"},
    {"id": "V5-V-04", "question": "Comenzar una actividad.", "answer": "start"}
  ],
  "reading": {
    "text": "Every morning on vacation, I wake up early. I eat breakfast at the hotel. Then I visit museums. In the afternoon, I walk on the beach. In the evening, I return to the hotel.",
    "questions": [
      {"id": "R5-V-01", "question": "What does the tourist do first?", "options": ["Eat breakfast", "Wake up", "Visit museums"], "answer": "Wake up"},
      {"id": "R5-V-02", "question": "Where does the tourist eat breakfast?", "options": ["At a restaurant", "At the hotel", "On the beach"], "answer": "At the hotel"}
    ]
  },
  "listening": {
    "script": "I wake up at 7 AM. I eat breakfast at 8 AM. I visit the museum at 10 AM. I return to the hotel at 6 PM.",
    "questions": [
      {"id": "L5-V-01", "question": "What time does the tourist wake up?", "options": ["6 AM", "7 AM", "8 AM"], "answer": "7 AM"}
    ]
  },
  "speaking": [
    {"id": "S5-V-01", "prompt": "Describe your routine: Say 'I wake up at 7 AM.'"}
  ],
  "writing": [
    {"id": "W5-V-01", "type": "unscramble", "words": ["visit", "I", "museums", "every", "day"], "answer": "I visit museums every day"}
  ],
  "pronunciation": [
    {"id": "P5-V-01", "phrase": "I wake up early.", "focus": "Linking: 'wake up' sounds like 'way-kup'"}
  ]
}
$$::jsonb);

-- LECCIÓN 6: Viajes - Reservaciones de Hotel
INSERT INTO lesson_content_variants (lesson_id, world_type, title, mcer_goal, theory, exercises)
VALUES (6, 'viajes', 'Hotel Reservations', 'Make hotel reservations using Have/Has',
'Use I/You/We/They have got. He/She/It has got. Vocabulary: reservation, room, key, receptionist.',
$$
{
  "grammar": [
    {"id": "G6-V-01", "type": "multiple_choice", "question": "I ___ got a reservation.", "options": ["have", "has", "am"], "answer": "have"},
    {"id": "G6-V-02", "type": "multiple_choice", "question": "The hotel ___ got a pool.", "options": ["have", "has", "is"], "answer": "has"},
    {"id": "G6-V-03", "type": "multiple_choice", "question": "They ___ got two suitcases.", "options": ["have", "has", "are"], "answer": "have"},
    {"id": "G6-V-04", "type": "unscramble", "words": ["got", "have", "I", "a", "reservation"], "answer": "I have got a reservation"}
  ],
  "vocabulary": [
    {"id": "V6-V-01", "question": "Reserva anticipada de hotel.", "answer": "reservation"},
    {"id": "V6-V-02", "question": "Lugar donde duermes en el hotel.", "answer": "room"},
    {"id": "V6-V-03", "question": "Objeto para abrir la puerta.", "answer": "key"},
    {"id": "V6-V-04", "question": "Persona que te recibe en el hotel.", "answer": "receptionist"}
  ],
  "reading": {
    "text": "We have got a room with a view. It has got a balcony and a beautiful view of the ocean. The receptionist is very friendly. She has got our key.",
    "questions": [
      {"id": "R6-V-01", "question": "Does the room have a balcony?", "options": ["Yes", "No"], "answer": "Yes"},
      {"id": "R6-V-02", "question": "Who has the key?", "options": ["The tourist", "The receptionist", "The manager"], "answer": "The receptionist"}
    ]
  },
  "listening": {
    "script": "A: Have you got a reservation? B: Yes, I have. A: What is your name? B: My name is Carlos. A: Here is your key.",
    "questions": [
      {"id": "L6-V-01", "question": "Has Carlos got a reservation?", "options": ["Yes", "No"], "answer": "Yes"}
    ]
  },
  "speaking": [
    {"id": "S6-V-01", "prompt": "Say: 'I have got a reservation.'"}
  ],
  "writing": [
    {"id": "W6-V-01", "type": "unscramble", "words": ["has", "got", "She", "key", "the"], "answer": "She has got the key"}
  ],
  "pronunciation": [
    {"id": "P6-V-01", "phrase": "I have got a room.", "focus": "Contraction: 'have got' can sound like 'hav-got'"}
  ]
}
$$::jsonb);

-- LECCIÓN 7: Viajes - Pedir Comida
INSERT INTO lesson_content_variants (lesson_id, world_type, title, mcer_goal, theory, exercises)
VALUES (7, 'viajes', 'Ordering Food', 'Order food at a restaurant using Would like/How much',
'Use I would like... How much is/are...? Vocabulary: menu, order, bill, tip, waiter.',
$$
{
  "grammar": [
    {"id": "G7-V-01", "type": "multiple_choice", "question": "I ___ like a coffee, please.", "options": ["would", "do", "am"], "answer": "would"},
    {"id": "G7-V-02", "type": "multiple_choice", "question": "___ much is the meal?", "options": ["How", "What", "Where"], "answer": "How"},
    {"id": "G7-V-03", "type": "multiple_choice", "question": "Do you have ___ water?", "options": ["a", "some", "any"], "answer": "some"},
    {"id": "G7-V-04", "type": "unscramble", "words": ["would", "I", "like", "menu", "the"], "answer": "I would like the menu"}
  ],
  "vocabulary": [
    {"id": "V7-V-01", "question": "Lista de comida en restaurante.", "answer": "menu"},
    {"id": "V7-V-02", "question": "Pedir comida.", "answer": "order"},
    {"id": "V7-V-03", "question": "Pagar la cuenta.", "answer": "bill"},
    {"id": "V7-V-04", "question": "Propina para el mesero.", "answer": "tip"}
  ],
  "reading": {
    "text": "At the restaurant: A: Good evening! Here is the menu. B: Thank you. I would like the fish, please. A: How much is the fish? B: The fish is 15 dollars. A: And I would like some water.",
    "questions": [
      {"id": "R7-V-01", "question": "What does the customer order?", "options": ["Chicken", "Fish", "Beef"], "answer": "Fish"},
      {"id": "R7-V-02", "question": "How much is the fish?", "options": ["10 dollars", "15 dollars", "20 dollars"], "answer": "15 dollars"}
    ]
  },
  "listening": {
    "script": "A: What would you like? B: I would like some coffee, please. A: How much sugar? B: No sugar, please.",
    "questions": [
      {"id": "L7-V-01", "question": "What does the customer want?", "options": ["Tea", "Coffee", "Water"], "answer": "Coffee"}
    ]
  },
  "speaking": [
    {"id": "S7-V-01", "prompt": "Order food: Say 'I would like the fish, please.'"}
  ],
  "writing": [
    {"id": "W7-V-01", "type": "unscramble", "words": ["much", "How", "is", "the", "meal"], "answer": "How much is the meal"}
  ],
  "pronunciation": [
    {"id": "P7-V-01", "phrase": "I would like some water.", "focus": "Contraction: 'I would' can sound like 'I'd'"}
  ]
}
$$::jsonb);

-- LECCIÓN 8: Viajes - Comprar Recuerdos
INSERT INTO lesson_content_variants (lesson_id, world_type, title, mcer_goal, theory, exercises)
VALUES (8, 'viajes', 'Shopping for Souvenirs', 'Shop for souvenirs using There is/There are',
'Use There is + singular. There are + plural. Vocabulary: souvenir, shop, store, price, discount.',
$$
{
  "grammar": [
    {"id": "G8-V-01", "type": "multiple_choice", "question": "___ a souvenir shop near the hotel.", "options": ["There is", "There are", "It is"], "answer": "There is"},
    {"id": "G8-V-02", "type": "multiple_choice", "question": "How many museums ___ there?", "options": ["is", "are", "have"], "answer": "are"},
    {"id": "G8-V-03", "type": "multiple_choice", "question": "___ many stores in the mall.", "options": ["There is", "There are", "It is"], "answer": "There are"},
    {"id": "G8-V-04", "type": "unscramble", "words": ["is", "There", "shop", "a", "near"], "answer": "There is a shop near"}
  ],
  "vocabulary": [
    {"id": "V8-V-01", "question": "Objeto para recordar un viaje.", "answer": "souvenir"},
    {"id": "V8-V-02", "question": "Lugar donde compras cosas.", "answer": "shop"},
    {"id": "V8-V-03", "question": "Cuánto cuesta algo.", "answer": "price"},
    {"id": "V8-V-04", "question": "Rebaja en el precio.", "answer": "discount"}
  ],
  "reading": {
    "text": "There are many tourist attractions in the city. There is a museum near the hotel. There are two souvenir shops on the main street. The prices are good!",
    "questions": [
      {"id": "R8-V-01", "question": "Is there a museum near the hotel?", "options": ["Yes", "No"], "answer": "Yes"},
      {"id": "R8-V-02", "question": "How many souvenir shops are there?", "options": ["One", "Two", "Three"], "answer": "Two"}
    ]
  },
  "listening": {
    "script": "A: Is there a souvenir shop near here? B: Yes, there is. It is on the main street. A: Are there many things? B: Yes, there are many things.",
    "questions": [
      {"id": "L8-V-01", "question": "Where is the souvenir shop?", "options": ["Near the hotel", "On the main street", "In the mall"], "answer": "On the main street"}
    ]
  },
  "speaking": [
    {"id": "S8-V-01", "prompt": "Ask: 'Is there a souvenir shop near here?'"}
  ],
  "writing": [
    {"id": "W8-V-01", "type": "unscramble", "words": ["are", "There", "many", "stores", "the", "in", "mall"], "answer": "There are many stores in the mall"}
  ],
  "pronunciation": [
    {"id": "P8-V-01", "phrase": "There is a shop.", "focus": "Contraction: 'There is' can sound like 'There's'"}
  ]
}
$$::jsonb);

-- LECCIÓN 9: Viajes - Pedir Ayuda
INSERT INTO lesson_content_variants (lesson_id, world_type, title, mcer_goal, theory, exercises)
VALUES (9, 'viajes', 'Asking for Help', 'Ask for help using Can/Can''t',
'Use Can you...? Can I...? I can/can''t... Vocabulary: help, speak, understand, lost, direction.',
$$
{
  "grammar": [
    {"id": "G9-V-01", "type": "multiple_choice", "question": "___ you speak English?", "options": ["Do", "Can", "Are"], "answer": "Can"},
    {"id": "G9-V-02", "type": "multiple_choice", "question": "I ___ help you with your luggage.", "options": ["can", "am", "do"], "answer": "can"},
    {"id": "G9-V-03", "type": "multiple_choice", "question": "___ I take a photo?", "options": ["Do", "Can", "Am"], "answer": "Can"},
    {"id": "G9-V-04", "type": "unscramble", "words": ["can", "you", "help", "me"], "answer": "Can you help me"}
  ],
  "vocabulary": [
    {"id": "V9-V-01", "question": "Asistencia o auxilio.", "answer": "help"},
    {"id": "V9-V-02", "question": "Hablar un idioma.", "answer": "speak"},
    {"id": "V9-V-03", "question": "Comprender algo.", "answer": "understand"},
    {"id": "V9-V-04", "question": "Indicar el camino.", "answer": "direction"}
  ],
  "reading": {
    "text": "A: Excuse me, can you help me? I am lost. B: Yes, I can. Where do you want to go? A: I want to go to the museum. B: Go straight and turn left.",
    "questions": [
      {"id": "R9-V-01", "question": "Why does the tourist need help?", "options": ["He is hungry", "He is lost", "He is tired"], "answer": "He is lost"},
      {"id": "R9-V-02", "question": "Where does the tourist want to go?", "options": ["Hotel", "Restaurant", "Museum"], "answer": "Museum"}
    ]
  },
  "listening": {
    "script": "A: Can you speak Spanish? B: Yes, I can. A: I can't find my hotel. B: I can help you.",
    "questions": [
      {"id": "L9-V-01", "question": "Can the person speak Spanish?", "options": ["Yes", "No"], "answer": "Yes"}
    ]
  },
  "speaking": [
    {"id": "S9-V-01", "prompt": "Ask for help: Say 'Can you help me?'"}
  ],
  "writing": [
    {"id": "W9-V-01", "type": "unscramble", "words": ["can", "I", "take", "a", "photo"], "answer": "Can I take a photo"}
  ],
  "pronunciation": [
    {"id": "P9-V-01", "phrase": "Can you help me?", "focus": "Intonation rises for Yes/No questions"}
  ]
}
$$::jsonb);

-- LECCIÓN 10: Viajes - Planes Futuros
INSERT INTO lesson_content_variants (lesson_id, world_type, title, mcer_goal, theory, exercises)
VALUES (10, 'viajes', 'Future Travel Plans', 'Talk about future travel plans using Going to',
'Use I am going to + verb. We are going to + verb. Vocabulary: visit, travel, plan, trip.',
$$
{
  "grammar": [
    {"id": "G10-V-01", "type": "multiple_choice", "question": "I ___ going to visit the museum tomorrow.", "options": ["am", "is", "are"], "answer": "am"},
    {"id": "G10-V-02", "type": "multiple_choice", "question": "We ___ going to travel to Cancun next week.", "options": ["am", "is", "are"], "answer": "are"},
    {"id": "G10-V-03", "type": "multiple_choice", "question": "She ___ going to stay at a hotel.", "options": ["am", "is", "are"], "answer": "is"},
    {"id": "G10-V-04", "type": "unscramble", "words": ["going", "I", "am", "to", "travel"], "answer": "I am going to travel"}
  ],
  "vocabulary": [
    {"id": "V10-V-01", "question": "Ir a visitar un lugar.", "answer": "visit"},
    {"id": "V10-V-02", "question": "Ir de un lugar a otro.", "answer": "travel"},
    {"id": "V10-V-03", "question": "Idea de lo que harás.", "answer": "plan"},
    {"id": "V10-V-04", "question": "Viaje corto.", "answer": "trip"}
  ],
  "reading": {
    "text": "Next month I am going to travel to Europe. I am going to visit Paris and London. I am going to take many photos. I am going to eat at nice restaurants.",
    "questions": [
      {"id": "R10-V-01", "question": "Where is the person going to travel?", "options": ["Asia", "Europe", "Africa"], "answer": "Europe"},
      {"id": "R10-V-02", "question": "What cities is the person going to visit?", "options": ["Paris and London", "Rome and Madrid", "Berlin and Vienna"], "answer": "Paris and London"}
    ]
  },
  "listening": {
    "script": "A: What are you going to do next week? B: I am going to visit my family. A: Where do they live? B: They live in Cancun.",
    "questions": [
      {"id": "L10-V-01", "question": "What is the person going to do?", "options": ["Travel to Europe", "Visit family", "Start a new job"], "answer": "Visit family"}
    ]
  },
  "speaking": [
    {"id": "S10-V-01", "prompt": "Talk about plans: Say 'I am going to travel next month.'"}
  ],
  "writing": [
    {"id": "W10-V-01", "type": "unscramble", "words": ["going", "We", "are", "to", "visit", "Paris"], "answer": "We are going to visit Paris"}
  ],
  "pronunciation": [
    {"id": "P10-V-01", "phrase": "I am going to travel.", "focus": "Contraction: 'I am going to' can sound like 'I'm gonna'"}
  ]
}
$$::jsonb);

-- ==========================================
-- MUNDO: VIDA DIARIA (DAILY LIFE) - LECCIONES 1-10
-- ==========================================

-- LECCIÓN 1: Vida Diaria - Introducciones
INSERT INTO lesson_content_variants (lesson_id, world_type, title, mcer_goal, theory, exercises)
VALUES (1, 'vida_diaria', 'Daily Life Introductions', 'Introduce yourself and your neighborhood',
'Use I am, You are, He/She is. Vocabulary: house, neighbor, street, neighborhood, home.',
$$
{
  "grammar": [
    {"id": "G1-D-01", "type": "multiple_choice", "question": "I ___ from this neighborhood.", "options": ["am", "is", "are"], "answer": "am"},
    {"id": "G1-D-02", "type": "multiple_choice", "question": "My house ___ near the park.", "options": ["am", "is", "are"], "answer": "is"},
    {"id": "G1-D-03", "type": "multiple_choice", "question": "We ___ neighbors.", "options": ["am", "is", "are"], "answer": "are"},
    {"id": "G1-D-04", "type": "unscramble", "words": ["am", "I", "from", "this", "neighborhood"], "answer": "I am from this neighborhood"}
  ],
  "vocabulary": [
    {"id": "V1-D-01", "question": "Lugar donde vives.", "answer": "house"},
    {"id": "V1-D-02", "question": "Persona que vive cerca.", "answer": "neighbor"},
    {"id": "V1-D-03", "question": "Zona residencial.", "answer": "neighborhood"},
    {"id": "V1-D-04", "question": "Calle principal del barrio.", "answer": "street"}
  ],
  "reading": {
    "text": "Hi! I am Carlos. I am from this neighborhood. This is my house. It is small but comfortable. My neighbor is Ana. She is friendly. We are happy here.",
    "questions": [
      {"id": "R1-D-01", "question": "What is Carlos's neighbor's name?", "options": ["María", "Ana", "Lucía"], "answer": "Ana"},
      {"id": "R1-D-02", "question": "Is the house big?", "options": ["Yes", "No"], "answer": "No"}
    ]
  },
  "listening": {
    "script": "A: Hello! Are you new here? B: No, I am not. I am from this neighborhood. A: Oh, nice! B: Yes, I am happy here.",
    "questions": [
      {"id": "L1-D-01", "question": "Is the person new?", "options": ["Yes", "No"], "answer": "No"}
    ]
  },
  "speaking": [
    {"id": "S1-D-01", "prompt": "Introduce yourself: Say 'I am from this neighborhood.'"}
  ],
  "writing": [
    {"id": "W1-D-01", "type": "unscramble", "words": ["is", "My", "near", "house", "the", "park"], "answer": "My house is near the park"}
  ],
  "pronunciation": [
    {"id": "P1-D-01", "phrase": "I am happy here.", "focus": "Linking: 'I am' sounds like 'I-yam'"}
  ]
}
$$::jsonb);

-- LECCIÓN 2: Vida Diaria - Preguntas del Barrio
INSERT INTO lesson_content_variants (lesson_id, world_type, title, mcer_goal, theory, exercises)
VALUES (2, 'vida_diaria', 'Questions About Your Neighborhood', 'Ask questions about your neighborhood',
'Use isn''t, aren''t. Questions: Is this...? Are you...? Vocabulary: open, closed, near, far.',
$$
{
  "grammar": [
    {"id": "G2-D-01", "type": "multiple_choice", "question": "Is the supermarket open? No, it ___.", "options": ["is", "isn't", "aren't"], "answer": "isn't"},
    {"id": "G2-D-02", "type": "multiple_choice", "question": "___ you at home?", "options": ["Is", "Am", "Are"], "answer": "Are"},
    {"id": "G2-D-03", "type": "multiple_choice", "question": "Is the pharmacy near here? No, it ___.", "options": ["is", "isn't", "aren't"], "answer": "isn't"},
    {"id": "G2-D-04", "type": "unscramble", "words": ["isn't", "The", "store", "open"], "answer": "The store isn't open"}
  ],
  "vocabulary": [
    {"id": "V2-D-01", "question": "Abierto para recibir clientes.", "answer": "open"},
    {"id": "V2-D-02", "question": "Cerrado al público.", "answer": "closed"},
    {"id": "V2-D-03", "question": "Cerca de un lugar.", "answer": "near"},
    {"id": "V2-D-04", "question": "Lejos de un lugar.", "answer": "far"}
  ],
  "reading": {
    "text": "A: Is the pharmacy near here? B: No, it isn't. But there is one near the park. A: Is the supermarket open? B: Yes, it is. It closes at 9 PM.",
    "questions": [
      {"id": "R2-D-01", "question": "Where is the pharmacy?", "options": ["Near here", "Near the park", "Near the school"], "answer": "Near the park"},
      {"id": "R2-D-02", "question": "Is the supermarket open?", "options": ["Yes", "No"], "answer": "Yes"}
    ]
  },
  "listening": {
    "script": "A: Is the bakery open today? B: No, it isn't. It's closed on Sundays. A: Is there another bakery? B: Yes, there is one on Main Street.",
    "questions": [
      {"id": "L2-D-01", "question": "Is the bakery open?", "options": ["Yes", "No"], "answer": "No"}
    ]
  },
  "speaking": [
    {"id": "S2-D-01", "prompt": "Ask: 'Is the supermarket open?'"}
  ],
  "writing": [
    {"id": "W2-D-01", "type": "unscramble", "words": ["is", "The", "pharmacy", "near", "here"], "answer": "The pharmacy is near here"}
  ],
  "pronunciation": [
    {"id": "P2-D-01", "phrase": "Is the store open?", "focus": "Intonation rises at the end of Yes/No questions"}
  ]
}
$$::jsonb);

-- LECCIÓN 3: Vida Diaria - Preguntas Wh en Casa
INSERT INTO lesson_content_variants (lesson_id, world_type, title, mcer_goal, theory, exercises)
VALUES (3, 'vida_diaria', 'Wh- Questions at Home', 'Ask for information at home using Wh- questions',
'Use Where, What, How much, How many. Vocabulary: address, how old, supermarket, apartment.',
$$
{
  "grammar": [
    {"id": "G3-D-01", "type": "multiple_choice", "question": "___ is the supermarket?", "options": ["What", "Where", "How"], "answer": "Where"},
    {"id": "G3-D-02", "type": "multiple_choice", "question": "___ is your address?", "options": ["Where", "What", "How"], "answer": "What"},
    {"id": "G3-D-03", "type": "multiple_choice", "question": "___ old is your son?", "options": ["How", "What", "Where"], "answer": "How"},
    {"id": "G3-D-04", "type": "unscramble", "words": ["is", "Where", "the", "supermarket"], "answer": "Where is the supermarket"}
  ],
  "vocabulary": [
    {"id": "V3-D-01", "question": "Domicilio de una persona.", "answer": "address"},
    {"id": "V3-D-02", "question": "Edad de una persona.", "answer": "how old"},
    {"id": "V3-D-03", "question": "Lugar para comprar alimentos.", "answer": "supermarket"},
    {"id": "V3-D-04", "question": "Vivienda en un edificio.", "answer": "apartment"}
  ],
  "reading": {
    "text": "A: Where is the supermarket? B: It is on Main Street. A: What is your address? B: My address is 123 Oak Avenue. A: How old is your son? B: He is 10 years old.",
    "questions": [
      {"id": "R3-D-01", "question": "Where is the supermarket?", "options": ["On Oak Avenue", "On Main Street", "On Park Road"], "answer": "On Main Street"},
      {"id": "R3-D-02", "question": "How old is the son?", "options": ["8 years", "10 years", "12 years"], "answer": "10 years"}
    ]
  },
  "listening": {
    "script": "A: Where do you live? B: I live in an apartment on Main Street. A: What is your address? B: It is 456 Oak Avenue.",
    "questions": [
      {"id": "L3-D-01", "question": "Where does the person live?", "options": ["A house", "An apartment", "A condo"], "answer": "An apartment"}
    ]
  },
  "speaking": [
    {"id": "S3-D-01", "prompt": "Ask: 'Where is the supermarket?'"}
  ],
  "writing": [
    {"id": "W3-D-01", "type": "unscramble", "words": ["what", "is", "your", "address"], "answer": "What is your address"}
  ],
  "pronunciation": [
    {"id": "P3-D-01", "phrase": "Where is the park?", "focus": "Intonation rises at the end of Wh- questions"}
  ]
}
$$::jsonb);

-- LECCIÓN 4: Vida Diaria - Describir la Casa
INSERT INTO lesson_content_variants (lesson_id, world_type, title, mcer_goal, theory, exercises)
VALUES (4, 'vida_diaria', 'Describing Your House', 'Describe your house using It is/They are',
'Use It is + adjective. They are + adjective. Vocabulary: small, big, comfortable, quiet.',
$$
{
  "grammar": [
    {"id": "G4-D-01", "type": "multiple_choice", "question": "The neighborhood ___ very quiet.", "options": ["am", "is", "are"], "answer": "is"},
    {"id": "G4-D-02", "type": "multiple_choice", "question": "The houses ___ small.", "options": ["am", "is", "are"], "answer": "are"},
    {"id": "G4-D-03", "type": "multiple_choice", "question": "The people ___ friendly.", "options": ["am", "is", "are"], "answer": "are"},
    {"id": "G4-D-04", "type": "unscramble", "words": ["is", "The", "house", "small"], "answer": "The house is small"}
  ],
  "vocabulary": [
    {"id": "V4-D-01", "question": "De tamaño reducido.", "answer": "small"},
    {"id": "V4-D-02", "question": "De gran tamaño.", "answer": "big"},
    {"id": "V4-D-03", "question": "Que da confort.", "answer": "comfortable"},
    {"id": "V4-D-04", "question": "Sin ruido.", "answer": "quiet"}
  ],
  "reading": {
    "text": "My neighborhood is quiet and safe. The streets are clean. The people are friendly. My house is small but comfortable. I love my neighborhood!",
    "questions": [
      {"id": "R4-D-01", "question": "Is the neighborhood noisy?", "options": ["Yes", "No"], "answer": "No"},
      {"id": "R4-D-02", "question": "Is the house big?", "options": ["Yes", "No"], "answer": "No"}
    ]
  },
  "listening": {
    "script": "A: Is your neighborhood quiet? B: Yes, it is very quiet. A: Are the people friendly? B: Yes, they are very friendly.",
    "questions": [
      {"id": "L4-D-01", "question": "Is the neighborhood quiet?", "options": ["Yes", "No"], "answer": "Yes"}
    ]
  },
  "speaking": [
    {"id": "S4-D-01", "prompt": "Describe your house: Say 'My house is small but comfortable.'"}
  ],
  "writing": [
    {"id": "W4-D-01", "type": "unscramble", "words": ["are", "The", "people", "friendly"], "answer": "The people are friendly"}
  ],
  "pronunciation": [
    {"id": "P4-D-01", "phrase": "My house is comfortable.", "focus": "Stress on 'comfortable': KUMF-ter-bul"}
  ]
}
$$::jsonb);

-- LECCIÓN 5: Vida Diaria - Rutinas Diarias
INSERT INTO lesson_content_variants (lesson_id, world_type, title, mcer_goal, theory, exercises)
VALUES (5, 'vida_diaria', 'Daily Routines', 'Talk about your daily routine using Present Simple',
'Use I/You/We/They + verb. He/She/It + verb+s. Vocabulary: wake up, go to work, return, cook.',
$$
{
  "grammar": [
    {"id": "G5-D-01", "type": "multiple_choice", "question": "I ___ (go) to the supermarket every Saturday.", "options": ["go", "goes", "going"], "answer": "go"},
    {"id": "G5-D-02", "type": "multiple_choice", "question": "My neighbor ___ (walk) his dog every evening.", "options": ["walk", "walks", "walking"], "answer": "walks"},
    {"id": "G5-D-03", "type": "multiple_choice", "question": "We ___ (cook) dinner at 7 PM.", "options": ["cook", "cooks", "cooking"], "answer": "cook"},
    {"id": "G5-D-04", "type": "unscramble", "words": ["go", "I", "to", "work", "every", "day"], "answer": "I go to work every day"}
  ],
  "vocabulary": [
    {"id": "V5-D-01", "question": "Ir al trabajo.", "answer": "go to work"},
    {"id": "V5-D-02", "question": "Regresar a casa.", "answer": "return"},
    {"id": "V5-D-03", "question": "Preparar comida.", "answer": "cook"},
    {"id": "V5-D-04", "question": "Caminar al perro.", "answer": "walk"}
  ],
  "reading": {
    "text": "I wake up at 7 AM. I go to work by bus. I return home at 6 PM. I cook dinner and watch TV. On weekends, I go to the supermarket.",
    "questions": [
      {"id": "R5-D-01", "question": "What time does the person wake up?", "options": ["6 AM", "7 AM", "8 AM"], "answer": "7 AM"},
      {"id": "R5-D-02", "question": "How does the person go to work?", "options": ["By car", "By bus", "Walking"], "answer": "By bus"}
    ]
  },
  "listening": {
    "script": "I wake up at 6 AM. I take a shower. I eat breakfast. I go to work at 8 AM. I return home at 5 PM.",
    "questions": [
      {"id": "L5-D-01", "question": "What does the person do first?", "options": ["Eat breakfast", "Take a shower", "Wake up"], "answer": "Wake up"}
    ]
  },
  "speaking": [
    {"id": "S5-D-01", "prompt": "Describe your routine: Say 'I go to work every day.'"}
  ],
  "writing": [
    {"id": "W5-D-01", "type": "unscramble", "words": ["cook", "I", "dinner", "at", "7", "PM"], "answer": "I cook dinner at 7 PM"}
  ],
  "pronunciation": [
    {"id": "P5-D-01", "phrase": "I go to work.", "focus": "Linking: 'go to' sounds like 'go-TO'"}
  ]
}
$$::jsonb);

-- LECCIÓN 6: Vida Diaria - Familia y Vecinos
INSERT INTO lesson_content_variants (lesson_id, world_type, title, mcer_goal, theory, exercises)
VALUES (6, 'vida_diaria', 'Family & Neighbors', 'Talk about family and neighbors using Have/Has',
'Use I/You/We/They have got. He/She/It has got. Vocabulary: car, dog, cat, apartment, house.',
$$
{
  "grammar": [
    {"id": "G6-D-01", "type": "multiple_choice", "question": "I ___ got a car.", "options": ["have", "has", "am"], "answer": "have"},
    {"id": "G6-D-02", "type": "multiple_choice", "question": "My house ___ got three bedrooms.", "options": ["have", "has", "is"], "answer": "has"},
    {"id": "G6-D-03", "type": "multiple_choice", "question": "We ___ got a dog.", "options": ["have", "has", "are"], "answer": "have"},
    {"id": "G6-D-04", "type": "unscramble", "words": ["got", "have", "I", "a", "car"], "answer": "I have got a car"}
  ],
  "vocabulary": [
    {"id": "V6-D-01", "question": "Vehículo personal.", "answer": "car"},
    {"id": "V6-D-02", "question": "Mascota común.", "answer": "dog"},
    {"id": "V6-D-03", "question": "Otra mascota común.", "answer": "cat"},
    {"id": "V6-D-04", "question": "Vivienda en un edificio.", "answer": "apartment"}
  ],
  "reading": {
    "text": "I have got a small apartment. It has got two rooms and a kitchen. My neighbor has got a cat. We have got a good relationship.",
    "questions": [
      {"id": "R6-D-01", "question": "How many rooms does the apartment have?", "options": ["One", "Two", "Three"], "answer": "Two"},
      {"id": "R6-D-02", "question": "What pet does the neighbor have?", "options": ["A dog", "A cat", "A bird"], "answer": "A cat"}
    ]
  },
  "listening": {
    "script": "A: Have you got a car? B: Yes, I have. A: Has your neighbor got a dog? B: No, he hasn't. He has got a cat.",
    "questions": [
      {"id": "L6-D-01", "question": "Has the person got a car?", "options": ["Yes", "No"], "answer": "Yes"}
    ]
  },
  "speaking": [
    {"id": "S6-D-01", "prompt": "Say: 'I have got a car.'"}
  ],
  "writing": [
    {"id": "W6-D-01", "type": "unscramble", "words": ["has", "got", "She", "a", "cat"], "answer": "She has got a cat"}
  ],
  "pronunciation": [
    {"id": "P6-D-01", "phrase": "I have got a dog.", "focus": "Contraction: 'have got' can sound like 'hav-got'"}
  ]
}
$$::jsonb);

-- LECCIÓN 7: Vida Diaria - Compras del Supermercado
INSERT INTO lesson_content_variants (lesson_id, world_type, title, mcer_goal, theory, exercises)
VALUES (7, 'vida_diaria', 'Grocery Shopping', 'Shop for groceries using Would like/How much',
'Use I would like... How much is/are...? Vocabulary: milk, bread, eggs, apples, price.',
$$
{
  "grammar": [
    {"id": "G7-D-01", "type": "multiple_choice", "question": "I need ___ milk and ___ bread.", "options": ["a", "some", "any"], "answer": "some"},
    {"id": "G7-D-02", "type": "multiple_choice", "question": "___ much are the apples?", "options": ["How", "What", "Where"], "answer": "How"},
    {"id": "G7-D-03", "type": "multiple_choice", "question": "Do you have ___ eggs?", "options": ["a", "some", "any"], "answer": "any"},
    {"id": "G7-D-04", "type": "unscramble", "words": ["much", "How", "are", "the", "apples"], "answer": "How much are the apples"}
  ],
  "vocabulary": [
    {"id": "V7-D-01", "question": "Bebida blanca de vaca.", "answer": "milk"},
    {"id": "V7-D-02", "question": "Alimento de harina.", "answer": "bread"},
    {"id": "V7-D-03", "question": "Huevos de gallina.", "answer": "eggs"},
    {"id": "V7-D-04", "question": "Fruta roja o verde.", "answer": "apples"}
  ],
  "reading": {
    "text": "At the supermarket: A: I need some milk and bread. B: How much are the apples? A: The apples are 2 dollars per kilo. B: And how much is the milk? A: The milk is 1 dollar.",
    "questions": [
      {"id": "R7-D-01", "question": "What does the person need?", "options": ["Milk and eggs", "Milk and bread", "Bread and eggs"], "answer": "Milk and bread"},
      {"id": "R7-D-02", "question": "How much are the apples?", "options": ["1 dollar", "2 dollars", "3 dollars"], "answer": "2 dollars"}
    ]
  },
  "listening": {
    "script": "A: How much is the bread? B: The bread is 50 cents. A: I would like two loaves, please. B: Here you are.",
    "questions": [
      {"id": "L7-D-01", "question": "How much is the bread?", "options": ["50 cents", "1 dollar", "2 dollars"], "answer": "50 cents"}
    ]
  },
  "speaking": [
    {"id": "S7-D-01", "prompt": "Ask: 'How much are the apples?'"}
  ],
  "writing": [
    {"id": "W7-D-01", "type": "unscramble", "words": ["need", "I", "some", "milk"], "answer": "I need some milk"}
  ],
  "pronunciation": [
    {"id": "P7-D-01", "phrase": "I would like some bread.", "focus": "Contraction: 'I would' can sound like 'I'd'"}
  ]
}
$$::jsonb);

-- LECCIÓN 8: Vida Diaria - Tiendas del Barrio
INSERT INTO lesson_content_variants (lesson_id, world_type, title, mcer_goal, theory, exercises)
VALUES (8, 'vida_diaria', 'Stores in Your Area', 'Talk about stores using There is/There are',
'Use There is + singular. There are + plural. Vocabulary: pharmacy, bakery, bank, park.',
$$
{
  "grammar": [
    {"id": "G8-D-01", "type": "multiple_choice", "question": "___ a pharmacy near here.", "options": ["There is", "There are", "It is"], "answer": "There is"},
    {"id": "G8-D-02", "type": "multiple_choice", "question": "How many supermarkets ___ there?", "options": ["is", "are", "have"], "answer": "are"},
    {"id": "G8-D-03", "type": "multiple_choice", "question": "___ many stores in the neighborhood.", "options": ["There is", "There are", "It is"], "answer": "There are"},
    {"id": "G8-D-04", "type": "unscramble", "words": ["is", "There", "pharmacy", "a", "near"], "answer": "There is a pharmacy near"}
  ],
  "vocabulary": [
    {"id": "V8-D-01", "question": "Lugar para comprar medicinas.", "answer": "pharmacy"},
    {"id": "V8-D-02", "question": "Lugar para comprar pan.", "answer": "bakery"},
    {"id": "V8-D-03", "question": "Lugar para guardar dinero.", "answer": "bank"},
    {"id": "V8-D-04", "question": "Área verde para descansar.", "answer": "park"}
  ],
  "reading": {
    "text": "There is a supermarket near my house. There are many stores in the neighborhood. There is a pharmacy on Main Street. There are two banks in the area.",
    "questions": [
      {"id": "R8-D-01", "question": "Is there a supermarket near the house?", "options": ["Yes", "No"], "answer": "Yes"},
      {"id": "R8-D-02", "question": "How many banks are there?", "options": ["One", "Two", "Three"], "answer": "Two"}
    ]
  },
  "listening": {
    "script": "A: Is there a bakery near here? B: Yes, there is. It is on Park Street. A: Are there many restaurants? B: Yes, there are three restaurants.",
    "questions": [
      {"id": "L8-D-01", "question": "Where is the bakery?", "options": ["On Main Street", "On Park Street", "Near the bank"], "answer": "On Park Street"}
    ]
  },
  "speaking": [
    {"id": "S8-D-01", "prompt": "Ask: 'Is there a pharmacy near here?'"}
  ],
  "writing": [
    {"id": "W8-D-01", "type": "unscramble", "words": ["are", "There", "many", "stores", "the", "in", "neighborhood"], "answer": "There are many stores in the neighborhood"}
  ],
  "pronunciation": [
    {"id": "P8-D-01", "phrase": "There is a park.", "focus": "Contraction: 'There is' can sound like 'There's'"}
  ]
}
$$::jsonb);

-- LECCIÓN 9: Vida Diaria - Pedir Ayuda a Vecinos
INSERT INTO lesson_content_variants (lesson_id, world_type, title, mcer_goal, theory, exercises)
VALUES (9, 'vida_diaria', 'Asking Neighbors for Help', 'Ask neighbors for help using Can/Can''t',
'Use Can you...? Can I...? I can/can''t... Vocabulary: help, phone, cook, carry, fix.',
$$
{
  "grammar": [
    {"id": "G9-D-01", "type": "multiple_choice", "question": "___ you help me?", "options": ["Do", "Can", "Are"], "answer": "Can"},
    {"id": "G9-D-02", "type": "multiple_choice", "question": "I ___ cook very well.", "options": ["can", "am", "do"], "answer": "can"},
    {"id": "G9-D-03", "type": "multiple_choice", "question": "___ I use your phone?", "options": ["Do", "Can", "Am"], "answer": "Can"},
    {"id": "G9-D-04", "type": "unscramble", "words": ["can", "you", "help", "me"], "answer": "Can you help me"}
  ],
  "vocabulary": [
    {"id": "V9-D-01", "question": "Asistencia o auxilio.", "answer": "help"},
    {"id": "V9-D-02", "question": "Dispositivo para llamar.", "answer": "phone"},
    {"id": "V9-D-03", "question": "Preparar comida.", "answer": "cook"},
    {"id": "V9-D-04", "question": "Reparar algo.", "answer": "fix"}
  ],
  "reading": {
    "text": "A: Excuse me, can you help me? I can't carry these bags. B: Yes, I can. Here you are. A: Thank you! Can you help me with the door? B: Of course!",
    "questions": [
      {"id": "R9-D-01", "question": "Why does the person need help?", "options": ["Can't open the door", "Can't carry bags", "Can't cook"], "answer": "Can't carry bags"},
      {"id": "R9-D-02", "question": "Can the neighbor help?", "options": ["Yes", "No"], "answer": "Yes"}
    ]
  },
  "listening": {
    "script": "A: Can you help me cook? B: Yes, I can. I can cook pasta. A: Can you fix the sink? B: No, I can't. I am not a plumber.",
    "questions": [
      {"id": "L9-D-01", "question": "Can the person cook?", "options": ["Yes", "No"], "answer": "Yes"}
    ]
  },
  "speaking": [
    {"id": "S9-D-01", "prompt": "Ask for help: Say 'Can you help me?'"}
  ],
  "writing": [
    {"id": "W9-D-01", "type": "unscramble", "words": ["can", "I", "use", "your", "phone"], "answer": "Can I use your phone"}
  ],
  "pronunciation": [
    {"id": "P9-D-01", "phrase": "Can you help me?", "focus": "Intonation rises for Yes/No questions"}
  ]
}
$$::jsonb);

-- LECCIÓN 10: Vida Diaria - Planes del Fin de Semana
INSERT INTO lesson_content_variants (lesson_id, world_type, title, mcer_goal, theory, exercises)
VALUES (10, 'vida_diaria', 'Weekend Plans', 'Talk about weekend plans using Going to',
'Use I am going to + verb. We are going to + verb. Vocabulary: visit, buy, garden, family.',
$$
{
  "grammar": [
    {"id": "G10-D-01", "type": "multiple_choice", "question": "I ___ going to visit my family this weekend.", "options": ["am", "is", "are"], "answer": "am"},
    {"id": "G10-D-02", "type": "multiple_choice", "question": "We ___ going to buy a new car next year.", "options": ["am", "is", "are"], "answer": "are"},
    {"id": "G10-D-03", "type": "multiple_choice", "question": "She ___ going to cook dinner tonight.", "options": ["am", "is", "are"], "answer": "is"},
    {"id": "G10-D-04", "type": "unscramble", "words": ["going", "I", "am", "to", "visit", "family"], "answer": "I am going to visit family"}
  ],
  "vocabulary": [
    {"id": "V10-D-01", "question": "Ir a visitar a alguien.", "answer": "visit"},
    {"id": "V10-D-02", "question": "Adquirir algo.", "answer": "buy"},
    {"id": "V10-D-03", "question": "Área para plantas.", "answer": "garden"},
    {"id": "V10-D-04", "question": "Personas cercanas.", "answer": "family"}
  ],
  "reading": {
    "text": "This weekend I am going to visit my parents. I am going to help them in the garden. We are going to cook together. It is going to be fun!",
    "questions": [
      {"id": "R10-D-01", "question": "Who is the person going to visit?", "options": ["Friends", "Parents", "Neighbors"], "answer": "Parents"},
      {"id": "R10-D-02", "question": "What are they going to do?", "options": ["Go to the movies", "Work in the garden", "Go shopping"], "answer": "Work in the garden"}
    ]
  },
  "listening": {
    "script": "A: What are you going to do this weekend? B: I am going to buy some groceries. A: Are you going to cook? B: Yes, I am going to cook pasta.",
    "questions": [
      {"id": "L10-D-01", "question": "What is the person going to do?", "options": ["Visit family", "Buy groceries", "Go to work"], "answer": "Buy groceries"}
    ]
  },
  "speaking": [
    {"id": "S10-D-01", "prompt": "Talk about plans: Say 'I am going to visit my family.'"}
  ],
  "writing": [
    {"id": "W10-D-01", "type": "unscramble", "words": ["going", "We", "are", "to", "cook", "together"], "answer": "We are going to cook together"}
  ],
  "pronunciation": [
    {"id": "P10-D-01", "phrase": "I am going to visit.", "focus": "Contraction: 'I am going to' can sound like 'I'm gonna'"}
  ]
}
$$::jsonb);

-- ==========================================
-- VERIFICACIÓN
-- ==========================================
SELECT '✅ Tabla lesson_content_variants creada con 20 lecciones (10 Viajes + 10 Vida Diaria).' AS status;
SELECT COUNT(*) as total_lessons FROM lesson_content_variants;
SELECT world_type, COUNT(*) as lessons_per_world FROM lesson_content_variants GROUP BY world_type;
