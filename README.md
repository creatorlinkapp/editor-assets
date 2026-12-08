# editor-assets
Creatorlink editor static assets

## 올리는 형식 (261208)
- 사진은 **webp**, 영상은 **mp4** 만 새로 올린다. jpg · png · gif · mov 는 올리지 않는다(자세한 기준 · 변환 명령: [AGENTS.md](AGENTS.md)).
- 푸시 · PR 때 자동 검사(`.github/workflows/asset-check.yml`)가 새 파일 형식을 확인한다.

## 견본 사진 · 영상 주소 규칙 (261208 수정)
- 편집기 견본은 모두 이 저장소 기준이다. 사내 저장소(i.addblock.net) 주소를 직접 쓰지 않는다.
- 좌측 사이트(사내 저장소) 견본: `img/addblock/`(사내 저장소와 같은 하위 경로 · 사진 webp · 영상 mp4). editor.html 은 `abWebp('sample/…jpg')` · `CL_ASSET+'…'`(= 이 저장소 `img/addblock/`)로 부른다.
- 그 밖: 편집기에서 만든 자산(ba/ · help/ · 폰트)과 견본(content-sample · image-sample · etc-sample · gallery-sample 등).
