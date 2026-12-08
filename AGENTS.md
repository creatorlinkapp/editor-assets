# editor-assets 작업 규칙 (사람 · Claude Code · Codex 공통)

편집기(editor.html)가 부르는 견본 사진 · 영상 · 폰트를 GitHub Pages(creatorlinkapp.github.io/editor-assets/)로 내보내는 저장소. 비공개 · 사내 전용 — 파일 · 주소를 외부 서비스에 올리지 않는다. 응답 · 커밋 메시지는 한국어.

## 올릴 수 있는 형식
- 사진: **webp 만**. 품질 80~85, 긴 변 2560px 이하(썸네일 · 카드 사진은 실제 표시 크기의 2배 이내).
- 영상: **mp4 만**(H.264 · yuv420p · `-movflags +faststart` · 1080p 이하). 소리가 필요 없으면 소리 트랙을 뺀다.
- webm: 투명 배경이 필요하거나 이미 mp4 와 짝으로 쓰는 경우에만.
- 그대로 두는 것: svg · woff2 등 폰트 · json.
- **올리지 않는 형식: jpg · jpeg · png · gif · mov · avi · bmp · tif · heic.** 원본은 webp · mp4 로 바꿔서 올린다.
- 이미 있는 jpg · png 는 지우지 않는다(편집기 · 옛 파일이 아직 부를 수 있다). 바꿀 때는 같은 이름의 webp 를 옆에 두고 editor.html 참조를 바꾼다.

## 바꾸는 법(예)
- 사진: `cwebp -q 82 in.jpg -o out.webp` 또는 sharp · Squoosh.
- 영상: `ffmpeg -i in.mov -c:v libx264 -crf 24 -preset slow -pix_fmt yuv420p -movflags +faststart -an out.mp4`(소리가 필요하면 `-an` 대신 `-c:a aac -b:a 128k`).
- 다시 인코딩한 영상은 원본과 눈으로 비교하고, 원본보다 크면 원본을 둔다.

## 경로
- 좌측 사이트(사내 저장소 i.addblock.net) 견본: `img/addblock/` — 사내 저장소와 같은 하위 경로 · 사진은 webp · 영상은 mp4. 편집기는 `abWebp('sample/…jpg')` · `CL_ASSET+'…'` 로 부른다.
- 편집기에서 만든 자산: `img/ba/` · `ba/` · `help/` · 폰트.

## 자동 검사
- 푸시 · PR 때 `.github/workflows/asset-check.yml` 이 `tools/asset-check.sh` 를 돌린다.
- 새로 추가한 파일에 올리지 않는 형식이 있으면 실패(빨간 ✕)하고 파일 목록을 보여 준다. 사진 1MB · 영상 10MB 를 넘는 새 파일은 경고만.
- 올리기 전 로컬 확인(Git Bash 또는 sh): `sh tools/asset-check.sh origin/main..HEAD`
