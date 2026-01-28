@ECHO OFF
SETLOCAL

SqlCmd  -U sasa -P REw2@$#05Uu4lzK -S 54.39.18.172,1434 -Q "use alps_bvalley_live; Execute [dbo].[USP_MakePayout];"

ENDLOCAL
