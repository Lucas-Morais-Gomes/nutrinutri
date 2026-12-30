"""Baixa as fotos dos exercícios do free-exercise-db e gera as prévias animadas.

Fonte: https://github.com/yuhonas/free-exercise-db (Unlicense / domínio público).
Cada exercício tem dois quadros (início e fim do movimento). Usamos o primeiro
como foto e alternamos os dois na prévia animada.

Uso:
  python tool/fetch_workout_media.py            # baixa o que falta
  python tool/fetch_workout_media.py --force    # baixa tudo de novo

O script é idempotente: só busca de novo um exercício quando o `photo.webp`
não existe (ou quando `--force` é passado). As fontes ficam em
`assets/workouts/media_sources.json`, os caminhos no `plans.json` e o
resumo legível em `assets/workouts/CREDITS.md`.
"""

import io
import json
import os
import sys
import time

import requests
from PIL import Image, ImageOps

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
WORKOUTS = os.path.join(ROOT, "assets", "workouts")
SEED = os.path.join(WORKOUTS, "plans.json")
CREDITS = os.path.join(WORKOUTS, "CREDITS.md")
SOURCES = os.path.join(WORKOUTS, "media_sources.json")

BASE = "https://raw.githubusercontent.com/yuhonas/free-exercise-db/main/exercises"
REPO = "https://github.com/yuhonas/free-exercise-db/tree/main/exercises"

PHOTO_SIZE = 512
PHOTO_LIMIT = 120 * 1024
PREVIEW_SIZE = 480
PREVIEW_LIMIT = 1500 * 1024

# slug no seed -> (pasta do dataset, nome legível)
DATASET = {
    "supino-reto-maquina": ("Machine_Bench_Press", "Machine Bench Press"),
    "supino-inclinado-halteres": ("Incline_Dumbbell_Press", "Incline Dumbbell Press"),
    "crucifixo-maquina": ("Butterfly", "Butterfly (pec deck)"),
    "desenvolvimento-maquina": (
        "Machine_Shoulder_Military_Press",
        "Machine Shoulder (Military) Press",
    ),
    "elevacao-lateral-a": ("Side_Lateral_Raise", "Side Lateral Raise"),
    "triceps-corda": (
        "Triceps_Pushdown_-_Rope_Attachment",
        "Triceps Pushdown - Rope Attachment",
    ),
    "leg-press-45": ("Leg_Press", "Leg Press"),
    "cadeira-extensora-a": ("Leg_Extensions", "Leg Extensions"),
    "mesa-flexora": ("Lying_Leg_Curls", "Lying Leg Curls"),
    "cadeira-flexora-a": ("Seated_Leg_Curl", "Seated Leg Curl"),
    "panturrilha-sentada": ("Seated_Calf_Raise", "Seated Calf Raise"),
    "puxada-frontal-aberta": ("Wide-Grip_Lat_Pulldown", "Wide-Grip Lat Pulldown"),
    "remada-baixa": ("Seated_Cable_Rows", "Seated Cable Rows"),
    "remada-articulada": ("Smith_Machine_Bent_Over_Row", "Smith Machine Bent Over Row"),
    "pulldown-bracos-estendidos": ("Straight-Arm_Pulldown", "Straight-Arm Pulldown"),
    "crucifixo-inverso-maquina": ("Reverse_Machine_Flyes", "Reverse Machine Flyes"),
    "rosca-direta": ("Barbell_Curl", "Barbell Curl"),
    "rosca-martelo": ("Hammer_Curls", "Hammer Curls"),
    "agachamento-smith": ("Smith_Machine_Squat", "Smith Machine Squat"),
    "cadeira-extensora-b": ("Leg_Extensions", "Leg Extensions"),
    "cadeira-flexora-b": ("Seated_Leg_Curl", "Seated Leg Curl"),
    "panturrilha-em-pe": ("Standing_Calf_Raises", "Standing Calf Raises"),
    "abdominal-maquina": ("Ab_Crunch_Machine", "Ab Crunch Machine"),
    "prancha": ("Plank", "Plank"),
    "supino-inclinado-maquina": (
        "Smith_Machine_Incline_Bench_Press",
        "Smith Machine Incline Bench Press",
    ),
    "puxada-frontal-neutra": (
        "Close-Grip_Front_Lat_Pulldown",
        "Close-Grip Front Lat Pulldown",
    ),
    "remada-unilateral": ("One-Arm_Dumbbell_Row", "One-Arm Dumbbell Row"),
    "elevacao-lateral-b": ("Side_Lateral_Raise", "Side Lateral Raise"),
    "triceps-polia": ("Triceps_Pushdown", "Triceps Pushdown"),
    "rosca-alternada": (
        "Dumbbell_Alternate_Bicep_Curl",
        "Dumbbell Alternate Bicep Curl",
    ),
    # Calistenia
    "flexao-tradicional": ("Push-Up_Wide", "Push-Up Wide"),
    "pike-push-up": ("Decline_Push-Up", "Decline Push-Up"),
    "flexao-diamante": (
        "Push-Ups_-_Close_Triceps_Position",
        "Push-Ups - Close Triceps Position",
    ),
    "hollow-body-hold": ("Plank", "Plank"),
    "agachamento-calistenia": ("Bodyweight_Squat", "Bodyweight Squat"),
    "afundo-atras": ("Crossover_Reverse_Lunge", "Reverse Lunge with Torso Rotation"),
    "elevacao-pelvica": ("Butt_Lift_Bridge", "Butt Lift (Bridge)"),
    "hamstring-slides": (
        "Platform_Hamstring_Slides",
        "Platform Hamstring Slides",
    ),
    "reverse-crunch": ("Reverse_Crunch", "Reverse Crunch"),
    "remada-curvada-mochila": ("Bent_Over_Barbell_Row", "Bent Over Barbell Row"),
    "remada-toalha": ("Inverted_Row", "Inverted Row"),
    "rosca-biceps-mochila": ("Dumbbell_Bicep_Curl", "Dumbbell Bicep Curl"),
    "extensao-punho": (
        "Seated_Dumbbell_Palms-Up_Wrist_Curl",
        "Seated Dumbbell Palms-Up Wrist Curl",
    ),
    "seated-leg-lifts": ("Seated_Leg_Tucks", "Seated Leg Tucks"),
}

# Exercícios em que o primeiro quadro não é a posição de trabalho.
PHOTO_FRAME = {"prancha": 1, "hollow-body-hold": 1}


def fetch_frame(folder, index):
    url = f"{BASE}/{folder}/{index}.jpg"
    response = requests.get(url, timeout=60)
    response.raise_for_status()
    image = Image.open(io.BytesIO(response.content))
    image.load()
    return image.convert("RGB")


def square(image, size):
    return ImageOps.fit(image, (size, size), Image.LANCZOS)


def crop_box(image, size):
    """Caixa quadrada central comum aos dois quadros (evita tremer)."""
    width, height = image.size
    side = min(width, height)
    left = (width - side) // 2
    top = int((height - side) * 0.30)
    return (left, top, left + side, top + side)


def save_photo(image, path):
    height = image.size[1]
    quality = 82
    while quality >= 45:
        buffer = io.BytesIO()
        image.save(buffer, "WEBP", quality=quality, method=6)
        if buffer.tell() <= PHOTO_LIMIT:
            with open(path, "wb") as handle:
                handle.write(buffer.getvalue())
            return buffer.tell()
        quality -= 6
    raise RuntimeError(f"não consegui comprimir {path} ({height}px)")


def save_preview(frames, path):
    for quality in (80, 70, 62, 54):
        buffer = io.BytesIO()
        frames[0].save(
            buffer,
            "WEBP",
            save_all=True,
            append_images=frames[1:],
            duration=[900] * len(frames),
            loop=0,
            quality=quality,
            method=6,
        )
        if buffer.tell() <= PREVIEW_LIMIT:
            with open(path, "wb") as handle:
                handle.write(buffer.getvalue())
            return buffer.tell()
    raise RuntimeError(f"não consegui comprimir {path}")


def main():
    force = "--force" in sys.argv

    with open(SEED, encoding="utf-8") as handle:
        seed = json.load(handle)

    exercises = {}
    for plan in seed["plans"]:
        for exercise in plan["exercises"]:
            exercises[exercise["id"]] = exercise

    credits = {}
    if os.path.exists(SOURCES):
        with open(SOURCES, encoding="utf-8") as handle:
            credits = json.load(handle)

    missing = []
    for slug, (folder, title) in DATASET.items():
        exercise = exercises.get(slug)
        if exercise is None:
            print(f"! {slug}: não está no seed")
            continue

        photo_path = os.path.join(WORKOUTS, f"{slug}-photo.webp")
        preview_path = os.path.join(WORKOUTS, f"{slug}-preview.webp")

        exercise["photoAsset"] = f"assets/workouts/{slug}-photo.webp"
        exercise["previewAsset"] = f"assets/workouts/{slug}-preview.webp"

        if not force and os.path.exists(photo_path) and os.path.exists(preview_path):
            print(f"= {slug}: já existe")
            continue

        try:
            start = fetch_frame(folder, 0)
            try:
                end = fetch_frame(folder, 1)
            except Exception:  # noqa: BLE001 - alguns exercícios têm só um quadro
                end = start
        except Exception as error:  # noqa: BLE001 - log e continua
            print(f"! {slug}: download falhou ({error})")
            missing.append(slug)
            continue

        box = crop_box(start, PHOTO_SIZE)
        photo_source = end if PHOTO_FRAME.get(slug) == 1 else start
        photo_bytes = save_photo(
            square(photo_source.crop(crop_box(photo_source, PHOTO_SIZE)), PHOTO_SIZE),
            photo_path,
        )

        preview_frames = []
        for source in (start, end):
            frame = source.crop(crop_box(source, PREVIEW_SIZE))
            preview_frames.append(
                ImageOps.fit(frame, (PREVIEW_SIZE, PREVIEW_SIZE), Image.LANCZOS)
            )
        preview_bytes = save_preview(preview_frames, preview_path)

        credits[slug] = {
            "slug": slug,
            "name": exercise["name"],
            "title": title,
            "creator": "free-exercise-db (Unlicense / domínio público)",
            "license": "Unlicense",
            "license_url": "https://unlicense.org",
            "source": f"{REPO}/{folder}",
            "bytes": photo_bytes,
        }
        with open(SOURCES, "w", encoding="utf-8", newline="\n") as handle:
            json.dump(credits, handle, ensure_ascii=False, indent=2, sort_keys=True)
            handle.write("\n")

        print(
            f"+ {slug}: {photo_bytes // 1024} KB foto, {preview_bytes // 1024} KB prévia"
        )
        time.sleep(0.4)

    with open(SEED, "w", encoding="utf-8", newline="\n") as handle:
        json.dump(seed, handle, ensure_ascii=False, indent=2)
        handle.write("\n")

    lines = [
        "# Créditos das imagens dos exercícios",
        "",
        "Fotos e quadros das prévias vêm do ",
        "[free-exercise-db](https://github.com/yuhonas/free-exercise-db),",
        "publicado sob a [Unlicense](https://unlicense.org) (domínio público).",
        "Cada prévia alterna os dois quadros do movimento (início e fim).",
        "As imagens foram recortadas e convertidas para WebP.",
        "",
        "| Exercício no app | Exercício na base | Licença | Fonte |",
        "| --- | --- | --- | --- |",
    ]
    for credit in sorted(credits.values(), key=lambda item: item["slug"]):
        lines.append(
            "| {name} | {title} | {license} | [pasta]({source}) |".format(**credit)
        )
    lines.append("")

    with open(CREDITS, "w", encoding="utf-8", newline="\n") as handle:
        handle.write("\n".join(lines))

    total = 0
    for root, _, files in os.walk(WORKOUTS):
        for name in files:
            total += os.path.getsize(os.path.join(root, name))
    print(f"\nMídia total: {total / 1024 / 1024:.1f} MB, {len(missing)} sem imagem")
    if missing:
        print("Sem imagem: " + ", ".join(missing))


if __name__ == "__main__":
    main()
