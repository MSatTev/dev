Dim InSpec as bool

' Case 0: acceptance operator empty → no AC
    IF (acceptOperator = "") THEN
        InSpec = True
    ENDIF

    ' Prefix "<"  
    IF (prefix = "<") THEN
        
        ' Case 1,2,3
        IF (acceptOperator = "<") THEN
            InSpec = (totalEndotoxinContent <= acceptLimit)
        ENDIF
        ' Case 7,8,9
        IF (acceptOperator = "<=") THEN
            InSpec = (totalEndotoxinContent <= acceptLimit)
        ENDIF

    ENDIF

    ' Prefix empty
    IF (prefix = "") THEN
        ' Case 4,5,6
        IF (acceptOperator = "<") THEN
            InSpec = (totalEndotoxinContent < acceptLimit)

        ENDIF
        ' Case 10,11,12
        IF (acceptOperator = "<=") THEN
            InSpec = (totalEndotoxinContent <= acceptLimit)

        ENDIF

    ENDIF


