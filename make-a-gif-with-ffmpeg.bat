ECHO off
IF NOT DEFINED vtype SET "vtype=mp4"
set /p vtype="Enter file type of original file (default mp4): "

FOR /F "tokens=*" %%G IN ('dir /b *.%vtype%') DO ffmpeg -i "%%G" -filter_complex "[0:v] palettegen"  "%%~nG.png"

set /p starttime="Enter Start Time(hh:mm:ss.ms)(press Enter for the very beginning): "
IF NOT DEFINED starttime SET "starttime=0"
set /p duration="Enter Duration(hh:mm:ss.ms)(Press Enter for entire clip): "
IF NOT DEFINED duration SET "duration=0"
set framerate=12
set /p framerate="Enter the frames per second to capture (default %framerate%fps): "
set xscale=640
set /p xscale="Enter the resolution width (default %xscale% pixels): "
set yscale=-1
set /p yscale="Enter the resolution height (default %yscale%, determined by aspect ratio): "

FOR /F "tokens=*" %%G IN ('dir /b *.%vtype%') DO ffmpeg -ss %starttime% -t %duration% -i "%%G" -i "%%~nG.png" -filter_complex "[0:v] fps=%framerate%, scale=%xscale%:%yscale%, paletteuse" "%%~nG.gif"
