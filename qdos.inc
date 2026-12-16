;=============================================================================
; QLvi
;=============================================================================
; File:        qdos.inc
; Author:      Steve Jennen
; Copyright:   (c) 2026 Steve Jennen
; License:     BSD 2-Clause
; SPDX-License-Identifier: BSD-2-Clause
;
; Description:
;   System call selectors, BASIC vectors and limits shared by both images.
;
; Dependencies:
;   QDOS or SMSQ/E. Equates only, no runtime storage.
;
; Notes:
;   D0 selects the service within each trap group. Negative results are errors.
;=============================================================================

; Trap #1, jobs and common heap
MT_INF          equ     0
MT_CJOB         equ     1
MT_FRJOB        equ     5
MT_ACTIV        equ     $0a
MT_ALCHP        equ     $18
MT_RECHP        equ     $19

; Trap #2, channel lifecycle
IO_OPEN         equ     1
IO_CLOSE        equ     2
IO_DELET        equ     4

; Trap #3, byte streams, screen driver and files
IO_FBYTE        equ     1
IO_FSTRG        equ     3
IO_SBYTE        equ     5
IO_SSTRG        equ     7
SD_PXENQ        equ     $0a
SD_CHENQ        equ     $0b
SD_WDEF         equ     $0d
SD_CURE         equ     $0e
SD_CURS         equ     $0f
SD_POS          equ     $10
SD_SCRTP        equ     $19
SD_SCRBT        equ     $1a
SD_CLEAR        equ     $20
SD_CLRLN        equ     $23
SD_CLRRT        equ     $24
SD_SETPA        equ     $27
SD_SETST        equ     $28
SD_SETIN        equ     $29
SD_SETSZ        equ     $2d
FS_FLUSH        equ     $41
FS_HEADR        equ     $47
FS_LOAD         equ     $48

; Error results in D0.L
ERR_OM          equ     -3
ERR_NF          equ     -7
ERR_EX          equ     -8
ERR_EF          equ     -10
ERR_BP          equ     -15
ERR_FE          equ     -16

; SuperBASIC vector addresses and native filename limit
BP_INIT         equ     $110
CA_GTSTR        equ     $116
PATH_MAX        equ     64
