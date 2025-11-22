       IDENTIFICATION DIVISION.
       PROGRAM-ID. REPORTS.
       DATA DIVISION.
       LINKAGE SECTION.
       01  L-TRANS-COUNT PIC 9(9).
       01  L-TOTAL-AMOUNT S9(11)V99.
       01  L-MONTH-TOTAL OCCURS 12 PIC S9(11)V99.
       01  OUT-AMOUNT PIC -ZZZ,ZZZ,ZZ9.99.
       01  OUT-LINE PIC X(40).
       PROCEDURE DIVISION USING L-TRANS-COUNT L-TOTAL-AMOUNT L-MONTH-TOTAL.
           MOVE L-TOTAL-AMOUNT TO OUT-AMOUNT
           DISPLAY "" 
           DISPLAY "Resumo de Transacoes"
           DISPLAY "Total de Itens: " L-TRANS-COUNT
           DISPLAY "Valor Total:   " OUT-AMOUNT
           DISPLAY "" 
           PERFORM VARYING I FROM 1 BY 1 UNTIL I > 12
               MOVE L-MONTH-TOTAL(I) TO OUT-AMOUNT
               STRING "Mes " DELIMITED BY SIZE
                      I DELIMITED BY SIZE
                      ": " DELIMITED BY SIZE
                      OUT-AMOUNT DELIMITED BY SIZE
                      INTO OUT-LINE
               END-STRING
               DISPLAY OUT-LINE
           END-PERFORM
           GOBACK.
