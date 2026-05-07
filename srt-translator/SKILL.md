---
name: srt-translator
description: >
  Translate Korean SRT subtitle files into multiple languages simultaneously using parallel sub-agents.
  Each language is handled by a dedicated sub-agent launched at the same time for maximum speed.
  Preserves all SRT formatting exactly: block numbers, timecodes, HTML bold tags.
  Output files saved as STEM_LANG.srt in a STEM_번역/ folder next to the source file.

  Use when:
  - User says "자막 번역", "SRT 번역", "나라별 자막", "다국어 자막", "subtitle translate"
  - User provides a Korean .srt file and wants translations into other languages
  - User wants YouTube subtitle files for multiple countries/languages
  - User mentions translating subtitles with a file path ending in .srt
---

# SRT Translator

Translate a Korean SRT file into up to 17 languages in parallel — one sub-agent per language, all launched simultaneously.

## Workflow

1. **Confirm** the `.srt` file path and which languages to translate (default: all 17)
2. **Create** output directory: `<input_dir>/<stem>_번역/`
3. **Launch all agents in a single message** — each with `run_in_background: true`
4. **Report** `✅ lang_code` as each completion notification arrives
5. **Final summary**: run `ls -lh <output_dir>` and show the file list

## Agent Prompt Template

Use this exact prompt per language (substitute `{LANG_NAME}`, `{LANG_CODE}`, `{SRT_PATH}`, `{OUT_PATH}`):

```
Translate Korean SRT subtitle file to {LANG_NAME}.

Read the file at: {SRT_PATH}

Rules:
- Preserve ALL SRT structure exactly: block numbers, timecodes, <b> tags
- Translate ONLY the Korean text inside <b></b> tags
- Natural, fluent {LANG_NAME} — this is a lifestyle vlog (flowers, cooking, cafes, daily life)
- Keep Korean proper nouns as-is: place names, brand names, mascot names
- Do NOT translate timecodes or block numbers
- Preserve empty blocks as-is
- Preserve multi-line <b> structures on separate lines

Write the result to: {OUT_PATH}

Confirm how many blocks were translated.
```

## Supported Languages

| Code | 언어 | Code | 언어 |
|------|------|------|------|
| `en` | 영어 | `de` | 독일어 |
| `ja` | 일본어 | `zh` | 중국어(간체) |
| `fr` | 프랑스어 | `es` | 스페인어 |
| `pt` | 포르투갈어(브라질) | `it` | 이탈리아어 |
| `ru` | 러시아어 | `uk` | 우크라이나어 |
| `pl` | 폴란드어 | `bg` | 불가리아어 |
| `vi` | 베트남어 | `id` | 인도네시아어 |
| `th` | 태국어 | `tr` | 튀르키예어 |
| `ar` | 아랍어 | | |

## Output Naming Convention

```
/downloads/지혜자막(한국어).srt
  → /downloads/지혜자막(한국어)_번역/지혜자막(한국어)_en.srt
  → /downloads/지혜자막(한국어)_번역/지혜자막(한국어)_ja.srt
  → ...17 files total
```

## Critical Rules

- **All agents must be launched in a single message** — not sequentially
- **Every agent must use `run_in_background: true`**
- Track completions via task notifications; report `✅ <code>` per language as they finish
- If the user requests a subset of languages, only launch those agents
- Use `scripts/translate_srt.sh` to generate the `mkdir` and output path commands if needed
