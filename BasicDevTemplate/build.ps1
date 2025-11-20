del yourprog.bas

Get-Content .\src\sample.bas | python.exe number.py | Out-File sample.bas -Encoding ascii

python.exe fnxmgr.zip --port COM10 --binary sample.bas --address 28000
