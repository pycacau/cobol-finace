       IDENTIFICATION DIVISION.
       PROGRAM-ID. FINANCE.
       ENVIRONMENT DIVISION.
       INPUT-OUTPUT SECTION.
       FILE-CONTROL.
           SELECT TRANS-FILE ASSIGN TO CSV-FILE-NAME
               ORGANIZATION IS LINE SEQUENTIAL.
       DATA DIVISION.
       FILE SECTION.
       FD  TRANS-FILE.
       01  RECORD-LINE PIC X(256).
       WORKING-STORAGE SECTION.
       01  CSV-FILE-NAME PIC X(260) VALUE "data/transactions.csv".
       01  EOF-FLAG PIC X VALUE "N".
       01  F-DATE PIC X(10).
       01  F-DESC PIC X(80).
       01  F-CAT PIC X(40).
       01  F-AMOUNT-TXT PIC X(20).
       01  F-AMOUNT S9(9)V99 VALUE 0.
       01  TRANS-COUNT PIC 9(9) VALUE 0.
       01  TOTAL-AMOUNT S9(11)V99 VALUE 0.
       01  MONTH-TOTAL OCCURS 12 PIC S9(11)V99 VALUE 0.
       01  ARG-COUNT PIC 9(4) COMP VALUE 0.
       01  ARG-VALUE PIC X(260).
       01  I PIC 9(2) VALUE 1.
       01  M PIC 9(2) VALUE 0.
       LINKAGE SECTION.
       PROCEDURE DIVISION.
           ACCEPT ARG-COUNT FROM ARGUMENT-COUNT
           IF ARG-COUNT > 0
               ACCEPT ARG-VALUE FROM ARGUMENT-VALUE 1
               IF ARG-VALUE NOT = SPACES
                   MOVE ARG-VALUE TO CSV-FILE-NAME
               END-IF
           END-IF
           OPEN INPUT TRANS-FILE
           PERFORM UNTIL EOF-FLAG = "Y"
               READ TRANS-FILE
                   AT END MOVE "Y" TO EOF-FLAG
                   NOT AT END
                       MOVE SPACES TO F-DATE F-DESC F-CAT F-AMOUNT-TXT
                       UNSTRING RECORD-LINE DELIMITED BY ","
                           INTO F-DATE F-DESC F-CAT F-AMOUNT-TXT
                       IF F-DATE = SPACES
                           CONTINUE
                       END-IF
                       COMPUTE F-AMOUNT = FUNCTION NUMVAL(F-AMOUNT-TXT)
                       ADD 1 TO TRANS-COUNT
                       ADD F-AMOUNT TO TOTAL-AMOUNT
                       IF LENGTH OF F-DATE >= 7
                           COMPUTE M = FUNCTION NUMVAL(F-DATE(6:2))
                           IF M >= 1 AND M <= 12
                               ADD F-AMOUNT TO MONTH-TOTAL(M)
                           END-IF
                       END-IF
               END-READ
           END-PERFORM
           CLOSE TRANS-FILE
           CALL "REPORTS" USING TRANS-COUNT TOTAL-AMOUNT MONTH-TOTAL
           STOP RUN.
