import json
import os
import threading
from fastapi import APIRouter, HTTPException, Query
from pydantic import BaseModel
from typing import List, Optional, Dict, Any
from app.core.config import settings
from app.services.tutor_service import tutor

router = APIRouter(prefix="/api/course", tags=["Course"])

# ==========================================
# LOCAL JSON DATA LOADING
# ==========================================
DATA_DIR = os.path.join(os.path.dirname(os.path.dirname(__file__)), "data")
COURSE_CONTENT_PATH = os.path.join(DATA_DIR, "course_content.json")
PROGRESS_PATH = os.path.join(DATA_DIR, "progress.json")

_progress_lock = threading.Lock()

def _load_course_content():
    with open(COURSE_CONTENT_PATH, "r", encoding="utf-8") as f:
        return json.load(f)

def _load_progress() -> dict:
    if not os.path.exists(PROGRESS_PATH):
        return {}
    with open(PROGRESS_PATH, "r", encoding="utf-8") as f:
        return json.load(f)

def _save_progress(data: dict):
    with _progress_lock:
        with open(PROGRESS_PATH, "w", encoding="utf-8") as f:
            json.dump(data, f, ensure_ascii=False, indent=2)

course_data = _load_course_content()

# ==========================================
# MODELS
# ==========================================

class FeedbackRequest(BaseModel):
    question: str
    user_answer: str
    correct_answer: str
    common_mistakes: Optional[List[dict]] = None
    user_context: Optional[Dict[str, Any]] = None

class BatchFeedbackRequest(BaseModel):
    exercises: List[dict]
    user_context: Optional[Dict[str, Any]] = None

class AlternateExercisesRequest(BaseModel):
    skill: str
    subtopic_id: str
    theory: Optional[str] = ""
    title: Optional[str] = ""
    user_context: Optional[Dict[str, Any]] = None

class ProgressSaveRequest(BaseModel):
    user_id: str
    subtopic_id: str
    skill: str
    score: float
    attempts: int
    world: Optional[str] = "tecnm"

class ExamAnswerRequest(BaseModel):
    user_id: str
    world: str
    answers: List[dict]

# ==========================================
# CONTENT ENDPOINTS
# ==========================================

@router.get("/module/{module_id}/subtopics")
def get_module_subtopics(module_id: str, world: Optional[str] = Query(None)):
    if world and world in ['viajes', 'vida_diaria']:
        variants = course_data.get("lesson_content_variants", {}).get(world, {})
        subtopics = []
        for lesson_id_str, lesson in sorted(variants.items(), key=lambda x: int(x[0])):
            subtopics.append({
                "subtopic_id": f"A1-M01-ST{str(lesson_id_str).zfill(2)}",
                "title": lesson.get("title", ""),
                "sequence_order": int(lesson_id_str)
            })
        return subtopics

    module_subs = course_data.get("course_subtopics", {}).get(module_id, [])
    return [{"subtopic_id": s["subtopic_id"], "title": s["title"], "sequence_order": s["sequence_order"]} for s in module_subs]


@router.get("/subtopic/{subtopic_id}")
def get_subtopic(subtopic_id: str, world: Optional[str] = Query(None)):
    if world and world in ['viajes', 'vida_diaria']:
        lesson_num = int(subtopic_id.split('-')[-1].replace('ST', ''))
        variants = course_data.get("lesson_content_variants", {}).get(world, {})
        lesson = variants.get(str(lesson_num))
        if lesson:
            return {
                "subtopic_id": subtopic_id,
                "title": lesson.get("title", ""),
                "mcer_goal": lesson.get("mcer_goal", ""),
                "theory": lesson.get("theory", ""),
                "exercises": lesson.get("exercises", {})
            }
        raise HTTPException(status_code=404, detail="Subtopic not found")

    module_id = "-".join(subtopic_id.split('-')[:2])
    module_subs = course_data.get("course_subtopics", {}).get(module_id, [])
    for sub in module_subs:
        if sub["subtopic_id"] == subtopic_id:
            return sub

    raise HTTPException(status_code=404, detail="Subtopic not found")


# ==========================================
# FEEDBACK ENDPOINTS (Groq AI)
# ==========================================

@router.post("/feedback/batch")
def get_batch_feedback(request: BatchFeedbackRequest):
    try:
        result = tutor.evaluate_batch(request.exercises, request.user_context)
        return result
    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e))


@router.post("/feedback")
def get_feedback(request: FeedbackRequest):
    try:
        result = tutor.evaluate_batch([{
            "question": request.question,
            "user_answer": request.user_answer,
            "correct_answer": request.correct_answer
        }], request.user_context)
        return result
    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e))


@router.post("/generate-alternate")
def generate_alternate(request: AlternateExercisesRequest):
    try:
        result = tutor.generate_alternate_exercises(
            skill=request.skill,
            subtopic_id=request.subtopic_id,
            theory=request.theory,
            title=request.title,
            user_context=request.user_context
        )
        return result
    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e))


# ==========================================
# PROGRESS ENDPOINTS (local JSON persistence)
# ==========================================

@router.post("/progress/save")
def save_progress(request: ProgressSaveRequest):
    try:
        progress = _load_progress()
        key = f"{request.user_id}_{request.subtopic_id}_{request.skill}"

        if key in progress:
            old = progress[key]
            if request.score > old.get("score", 0):
                progress[key]["score"] = request.score
                progress[key]["attempts"] = request.attempts
                progress[key]["world"] = request.world
            else:
                progress[key]["attempts"] = request.attempts
        else:
            progress[key] = {
                "user_id": request.user_id,
                "subtopic_id": request.subtopic_id,
                "skill": request.skill,
                "score": request.score,
                "attempts": request.attempts,
                "world": request.world
            }

        _save_progress(progress)
        return {"status": "saved"}
    except Exception as e:
        print(f"Error saving progress: {e}")
        return {"status": "error", "detail": str(e)}


@router.get("/progress/{user_id}")
def get_progress(user_id: str, world: Optional[str] = Query(None)):
    try:
        progress = _load_progress()
        user_entries = [v for v in progress.values() if v.get("user_id") == user_id]
        if world:
            user_entries = [e for e in user_entries if e.get("world") == world]

        skills = ['grammar', 'vocabulary', 'reading', 'listening', 'writing', 'pronunciation']
        skill_stats = {}
        for skill in skills:
            skill_entries = [p for p in user_entries if p["skill"] == skill]
            if skill_entries:
                scores = [p["score"] for p in skill_entries]
                skill_stats[skill] = {
                    "avg_score": round(sum(scores) / len(scores), 1),
                    "lessons_completed": len(skill_entries),
                    "best_score": max(scores),
                    "total_lessons": 10
                }
            else:
                skill_stats[skill] = {"avg_score": 0, "lessons_completed": 0, "best_score": 0, "total_lessons": 10}

        total_entries = len(user_entries)
        total_possible = 60
        overall_completion = round((total_entries / total_possible) * 100, 1) if total_possible > 0 else 0

        all_scores = [p["score"] for p in user_entries]
        avg_all = round(sum(all_scores) / len(all_scores), 1) if all_scores else 0

        A1_THRESHOLDS = {
            "grammar": 70, "vocabulary": 70,
            "reading": 60, "listening": 60,
            "writing": 60, "pronunciation": 60
        }
        A1_MIN_LESSONS = 8

        skills_passed = {}
        for skill in skills:
            st = skill_stats[skill]
            threshold = A1_THRESHOLDS.get(skill, 60)
            skills_passed[skill] = st["avg_score"] >= threshold and st["lessons_completed"] >= A1_MIN_LESSONS

        a1_achieved = all(skills_passed.values())

        return {
            "user_id": user_id,
            "world": world,
            "skill_stats": skill_stats,
            "overall_completion": overall_completion,
            "overall_average": avg_all,
            "total_entries": total_entries,
            "a1_achieved": a1_achieved,
            "a1_skills_passed": skills_passed,
            "a1_thresholds": A1_THRESHOLDS
        }
    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e))


@router.get("/progress/{user_id}/subtopic/{subtopic_id}")
def get_subtopic_progress(user_id: str, subtopic_id: str):
    try:
        progress = _load_progress()
        skills = ['grammar', 'vocabulary', 'reading', 'listening', 'writing', 'pronunciation']
        result = {}
        for skill in skills:
            key = f"{user_id}_{subtopic_id}_{skill}"
            if key in progress:
                entry = progress[key]
                result[skill] = {
                    "score": entry.get("score", 0),
                    "attempts": entry.get("attempts", 0)
                }
            else:
                result[skill] = {"score": 0, "attempts": 0}
        return result
    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e))


@router.post("/exam/a1")
def submit_a1_exam(request: ExamAnswerRequest):
    try:
        A1_THRESHOLDS = {"grammar": 70, "vocabulary": 70, "reading": 60, "listening": 60, "writing": 60, "pronunciation": 60}

        skill_scores = {}
        for ans in request.answers:
            skill = ans.get("skill", "grammar")
            is_correct = ans.get("is_correct", False)
            if skill not in skill_scores:
                skill_scores[skill] = {"correct": 0, "total": 0}
            skill_scores[skill]["total"] += 1
            if is_correct:
                skill_scores[skill]["correct"] += 1

        results = {}
        for skill, data in skill_scores.items():
            pct = round((data["correct"] / data["total"]) * 100, 1) if data["total"] > 0 else 0
            threshold = A1_THRESHOLDS.get(skill, 60)
            results[skill] = {"score": pct, "passed": pct >= threshold, "threshold": threshold}

        a1_passed = all(r["passed"] for r in results.values())

        progress = _load_progress()
        for ans in request.answers:
            key = f"{request.user_id}_exam_{ans.get('skill', 'grammar')}"
            progress[key] = {
                "user_id": request.user_id,
                "subtopic_id": "A1_EXAM",
                "skill": ans.get("skill", "grammar"),
                "score": 100 if ans.get("is_correct") else 0,
                "attempts": 1,
                "world": request.world
            }
        _save_progress(progress)

        return {
            "exam_results": results,
            "a1_passed": a1_passed,
            "overall_score": round(sum(r["score"] for r in results.values()) / len(results), 1) if results else 0
        }
    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e))


# ==========================================
# GRAMMAR LIBRARY
# ==========================================
GRAMMAR_LIBRARY_PATH = os.path.join(DATA_DIR, "grammar_library.json")

@router.get("/grammar-library")
def get_grammar_library():
    try:
        with open(GRAMMAR_LIBRARY_PATH, "r", encoding="utf-8") as f:
            return json.load(f)
    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e))

@router.get("/grammar-library/{rule_id}")
def get_grammar_rule(rule_id: str):
    try:
        with open(GRAMMAR_LIBRARY_PATH, "r", encoding="utf-8") as f:
            data = json.load(f)
        for rule in data.get("rules", []):
            if rule["rule_id"] == rule_id:
                return rule
        raise HTTPException(status_code=404, detail=f"Regla '{rule_id}' no encontrada")
    except HTTPException:
        raise
    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e))

@router.get("/grammar-library/by-subtopic/{subtopic_id}")
def get_grammar_rules_by_subtopic(subtopic_id: str):
    try:
        with open(GRAMMAR_LIBRARY_PATH, "r", encoding="utf-8") as f:
            data = json.load(f)
        rules = [r for r in data.get("rules", []) if subtopic_id in r.get("subtopic_ids", [])]
        return {"subtopic_id": subtopic_id, "rules": rules}
    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e))
