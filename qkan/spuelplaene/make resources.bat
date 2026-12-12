@echo off
call "C:\Users\nb9255e\AppData\Local\Programs\OSGeo4W\bin\o4w_env.bat"
call "C:\Users\nb9255e\AppData\Local\Programs\OSGeo4W\bin\qt5_env.bat"
call "C:\Users\nb9255e\AppData\Local\Programs\OSGeo4W\bin\py3_env.bat"

@echo on
"C:\Users\nb9255e\AppData\Local\Programs\OSGeo4W\apps\Python312\Scripts\pyrcc5.exe" -o resources.py resources.qrc