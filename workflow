name: Extract mc-itemes

on:
  workflow_dispatch:

jobs:
  extract:
    runs-on: ubuntu-latest
    permissions:
      contents: write
    steps:
      - uses: actions/checkout@v4
      - name: Unzip into images/mc-itemes
        run: |
          mkdir -p images/mc-itemes
          unzip -o images/*.zip -d images/mc-itemes/
          find images/mc-itemes -mindepth 2 -type f -exec mv -t images/mc-itemes/ {} +
          find images/mc-itemes -mindepth 1 -type d -empty -delete
          rm -f images/*.zip
      - name: Commit extracted folder
        run: |
          git config user.name "github-actions[bot]"
          git config user.email "41898282+github-actions[bot]@users.noreply.github.com"
          git add images/mc-itemes
          git commit -m "Extract images into images/mc-itemes" || exit 0
          git push
