del .\Manual.pdf
rem Rename the file to markdown, so it gets picked up by pandoc.
rem ren export_notice._hidden export_notice.md
pandoc --from=gfm -s .\export_notice._hidden .\Home.md .\Quick-Start.md .\Included-Example-Content.md .\Troubleshooting.md .\Script-Parameter-Reference.md --pdf-engine=lualatex  -V "mainfont:Segoe UI" -V "monofont:Consolas" -V "geometry:margin=1in" -o Manual.pdf
rem ren export_notice.md export_notice._hidden
.\Manual.pdf
pause > nul