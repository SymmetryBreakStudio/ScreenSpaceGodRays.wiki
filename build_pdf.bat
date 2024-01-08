del .\Manual.pdf
pandoc --from=gfm -s .\manual_only\export_notice.md .\Home.md .\Quick-Start.md .\Troubleshooting.md .\Script-Parameter-Reference.md --pdf-engine=lualatex  -V "mainfont:Segoe UI" -V "monofont:Consolas" -V "geometry:margin=1in" -o Manual.pdf
.\Manual.pdf
pause > nul