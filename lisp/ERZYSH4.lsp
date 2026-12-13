;; ==============================================================================
;; ERZYSH TOOLKIT v4.0 — TURBO ARCH BRIDGE, ADVANCED DECK & SAP2000 DXF STUDIO
;; Refactored Edition (Optimized, Cleaned, Modular & Lightweight)
;; Compatible with AutoCAD 2020 - 2026 (Optimized for AutoCAD 2024+)
;; ==============================================================================
;; Smart AutoCAD Automation:
;;   [A] 2D Bridge Suite : EZA (Jagged), EZAG (Arch Gen), EZTZ (Truss), EZH (Hangers)
;;   [B] 3D Bridge Suite : EZ3D (Erector), EZB3D (Top Brace), EZDG (Advanced Deck), EZSAP
;;   [C] Drafting & Text : EZB, EZP, EZS, EZL, EZT, EZR, EZN, EZF, EZC, EZVA, EZV, EZVO, EZPLOT
;;   [D] Macro & DevTools: MC / EZM, PMC, RL / RELOAD, EZAR, EZ / ERZYSH, EZHELP
;; ==============================================================================


;; ==============================================================================
;; [ NATIVE RIBBON MANIFEST — EDIT DI SINI LALU KLIK RL / KETIK EZRIBBON ]
;; ==============================================================================
;; Format:
;;   PANEL | Judul Panel | #HexWarna
;;   LARGE | COMMAND | Label (\n = 2 baris) | Badge | Tooltip [| KEEPSEL]
;;   SMALL | COMMAND | Label | Badge | Tooltip [| KEEPSEL]
;;   COL   (opsional: mulai kolom baru untuk tombol SMALL; otomatis per 3 tombol)
;;
;; @RIBBON-START
;; PANEL | View & Auto-Plot | #00A3BF
;; LARGE | EZPLOT | Auto-Plot\nStudio | PLT | Plot otomatis objek/kotak (Single/Batch) + temp Defpoints box -> JPG/PNG/PDF/WEBP | KEEPSEL
;; LARGE | EZV    | View\nManager     | VW  | Simpan, Jump/Restore, & kelola Named Views + Pick Teks
;; LARGE | EZVO   | UTM-Safe\nZoom Obj | ZM | Pengganti ZOOM Object (Z -> O) anti-mental di koordinat UTM/Civil 3D | KEEPSEL
;;
;; PANEL | Drafting & Layout | #2684FF
;; LARGE | EZL    | Auto\nLayout      | EZL | Smart AutoLayout Loop: buat Layout baru + Auto-Zoom Viewport
;; SMALL | EZB    | Bulk Text         | EZB | Sinkronisasi isi teks antar-layout berdasarkan posisi
;; SMALL | EZP    | Page Num          | EZP | Penomoran halaman etiket otomatis/manual (X dari Y)
;; SMALL | EZS    | Scale Sync        | EZS | Injeksi skala Viewport (1:XX) otomatis ke teks etiket (konversi satuan Model -> Layout / UTM)
;; SMALL | EZT    | Title Sync        | EZT | Samakan teks judul gambar dengan nama Tab Layout
;; SMALL | EZR    | Regex Replace     | EZR | Find & Replace teks lintas layout dengan Regular Expression
;; SMALL | EZN    | Increment         | EZN | Penomoran berurutan cerdas pada teks atau atribut blok
;; SMALL | EZF    | Cross Find        | EZF | Cari teks di semua layout + Auto-Zoom ke hasil
;; SMALL | EZC    | Text Case         | EZC | Ubah huruf teks: UPPER, lower, Title Case, Sentence case
;; SMALL | EZVA   | VP Audit          | VA  | Audit Viewport (skala non-standar, ukuran nol) & Auto-Lock
;;
;; PANEL | Bridge 2D | #FF8B00
;; LARGE | EZAG   | Arch\nGenerator   | AG  | Parabolic / Circular Arch Generator (Busur + Tie-Beam N Segmen)
;; SMALL | EZA    | Curve Jagged      | EZA | Konversi kurva lengkung menjadi segmen patah (jagged)
;; SMALL | EZTZ   | Truss Web         | TZ  | Isi rangka batang Arch Truss (Warren, Pratt, Howe, Cross)
;; SMALL | EZH    | Hangers           | EZH | Advanced Hanger Generator (Vertical, Nielsen-Zigzag, Network Arch)
;;
;; PANEL | Bridge 3D & SAP2000 | #7B61FF
;; LARGE | EZDG   | 3D Deck\nGrid     | DG  | Advanced 3D Deck Grid (Offset, Faktor Stringer, Bracing & 3DFACE)
;; LARGE | EZSAP  | SAP2000\nDXF Studio | SAP | SAP2000 Smart Grid Studio: sanitasi geometri + batch export DXF
;; SMALL | EZ3D   | Arch 3D Erect     | 3D  | Berdirikan rangka 2D menjadi kembar 3D di atas deck EZDG
;; SMALL | EZB3D  | Top Bracing       | B3D | Multi-Bridge 3D Top Lateral Bracing (K-Truss, X, Diamond, Warren)
;; SMALL | EZSAPQ | SAP Quick-Run     | SQ  | Jalankan ulang EZSAP dengan konfigurasi terakhir secara cepat
;;
;; PANEL | Macro & DevTools | #2E9E6B
;; SMALL | MC       | Macro Rec      | MC  | Buka Menu Macro Recorder (Record / Stop / Play / Reset)
;; SMALL | PMC      | Play Macro     | PMC | Jalankan rekaman macro pada objek terpilih
;; SMALL | EZHELP   | Cheat Sheet    | ?   | Tampilkan panduan lengkap seluruh perintah ERZYSH Toolkit
;; SMALL | RL       | Hot-Reload     | RL  | Reload ERZYSH4.lsp + otomatis refresh Ribbon tanpa restart!
;; SMALL | EZAR     | Auto-Reload    | AR  | Toggle ON/OFF Auto-Reload Watcher saat file LISP disimpan
;; SMALL | EZRIBBON | Refresh Ribbon | RB  | Muat ulang tab Ribbon dari blok @RIBBON di ERZYSH4.lsp
;;
;; PANEL | Lisensi & Update | #D97706
;; LARGE | EZLICENSE | Status\nLisensi | LIC | Lihat status lisensi (Owner / Pro / Community), HWID perangkat, dan aktivasi License Key
;; LARGE | EZUPDATE  | Cek\nUpdate     | UPD | Periksa & pasang pembaruan terbaru ERZYSH Toolkit langsung dari GitHub Releases
;; @RIBBON-END

(vl-load-com)

;; ==============================================================================
;; [ SECTION 0: PERSISTENT GLOBAL MEMORY ]
;; ==============================================================================

;; Drafting & Layout Memory
(or *ez-mem:route* (setq *ez-mem:route* "Bulk"))
(or *ez-mem:start* (setq *ez-mem:start* 1))
(or *ez-mem:total* (setq *ez-mem:total* 1))
(or *ez-mem:numfmt* (setq *ez-mem:numfmt* "LP1 - 1"))
(or *ez-mem:targetTag* (setq *ez-mem:targetTag* nil))
(or *Erz_LastLayoutName* (setq *Erz_LastLayoutName* "Layout Baru"))
(or *Erz_LastPosIndex* (setq *Erz_LastPosIndex* "0"))
(or *Erz_LastTargetTabName* (setq *Erz_LastTargetTabName* "< Di Akhir Layout >"))
(or *Erz_LastVpPt* (setq *Erz_LastVpPt* nil))
(or *ez-mem:viewName* (setq *ez-mem:viewName* "View 1"))
(or *ez-mem:viewPad* (setq *ez-mem:viewPad* 0.05))
(or *ez-mem:plotMode* (setq *ez-mem:plotMode* "0"))
(or *ez-mem:plotFmt* (setq *ez-mem:plotFmt* "0"))
(or *ez-mem:plotRes* (setq *ez-mem:plotRes* "1"))
(or *ez-mem:plotCtb* (setq *ez-mem:plotCtb* "0"))
(or *ez-mem:plotPad* (setq *ez-mem:plotPad* 2.0))
(or *ez-mem:plotPrefix* (setq *ez-mem:plotPrefix* "Plot 1"))
(or *ez-mem:plotDir* (setq *ez-mem:plotDir* ""))
(or *ez-mem:plotOpen* (setq *ez-mem:plotOpen* "0"))
(or *ez-mem:scaleInUnit* (setq *ez-mem:scaleInUnit* "MM"))
(or *ez-mem:scaleOutUnit* (setq *ez-mem:scaleOutUnit* "MM"))

;; 2D Arch, Truss & Hanger Persistent Memory
(or *ez-mem:segCount* (setq *ez-mem:segCount* 12))
(or *ez-mem:archRise* (setq *ez-mem:archRise* 10.0))
(or *ez-mem:trussType* (setq *ez-mem:trussType* "Warren"))
(or *ez-mem:hangerType* (setq *ez-mem:hangerType* "Nielsen"))
(or *ez-mem:divMethod* (setq *ez-mem:divMethod* "SectionDist"))
(or *ez-mem:secDist* (setq *ez-mem:secDist* 5.0))
(or *ez-mem:netAng1* (setq *ez-mem:netAng1* 60.0))
(or *ez-mem:netAng2* (setq *ez-mem:netAng2* 120.0))

;; 3D Bridge Erector (EZ3D), Top Bracing (EZB3D) & Advanced Deck Grid (EZDG) Memory
(or *ez-mem:tiltAng* (setq *ez-mem:tiltAng* 0.0))
(or *ez-mem:bridgeWid* (setq *ez-mem:bridgeWid* 10000.0))
(or *ez-mem:brace3dType* (setq *ez-mem:brace3dType* "KTruss"))
(or *ez-mem:nodeMode3d* (setq *ez-mem:nodeMode3d* "ExistingNodes"))
(or *ez-mem:skipEnd* (setq *ez-mem:skipEnd* 2))
(or *ez-mem:minClearZ* (setq *ez-mem:minClearZ* 5000.0))
(or *ez-mem:strCount* (setq *ez-mem:strCount* 4))
(or *ez-mem:tieOffset* (setq *ez-mem:tieOffset* 0.0))
(or *ez-mem:trotWidth* (setq *ez-mem:trotWidth* 1000.0))
(or *ez-mem:trotElev* (setq *ez-mem:trotElev* 200.0))
(or *ez-mem:bridgeSpan* (setq *ez-mem:bridgeSpan* 60000.0))
(or *ez-mem:pelatElev* (setq *ez-mem:pelatElev* 0.0))
(or *ez-mem:ez3dSelMode* (setq *ez-mem:ez3dSelMode* "MultiPick"))
(or *ez-mem:ez3dBaseMode* (setq *ez-mem:ez3dBaseMode* "AutoLeft"))
(or *ez-mem:ez3dPlaceMode* (setq *ez-mem:ez3dPlaceMode* "KeepRelative"))
(or *ez-mem:ez3dArrayDist* (setq *ez-mem:ez3dArrayDist* 25000.0))

;; SAP2000 Smart Grid & Batch DXF Studio (EZSAP) Memory
(or *ez-mem:sapSelMode* (setq *ez-mem:sapSelMode* "AutoCluster"))
(or *ez-mem:sapOutDir* (setq *ez-mem:sapOutDir* ""))
(or *ez-mem:sapNamePat* (setq *ez-mem:sapNamePat* "MODEL {COL} 1.{VAL}"))
(or *ez-mem:sapColNames* (setq *ez-mem:sapColNames* "Straight,Kabel W,40,50,60"))
(or *ez-mem:sapStartVal* (setq *ez-mem:sapStartVal* 17))
(or *ez-mem:sapStepVal* (setq *ez-mem:sapStepVal* 1))
(or *ez-mem:sapResetVal* (setq *ez-mem:sapResetVal* "1"))
(or *ez-mem:sapZeroOrigin* (setq *ez-mem:sapZeroOrigin* "1"))
(or *ez-mem:sapSanitize* (setq *ez-mem:sapSanitize* "1"))
(or *ez-mem:sapAskTag* (setq *ez-mem:sapAskTag* "0"))
(or *ez-mem:sapClusterMode* (setq *ez-mem:sapClusterMode* "AutoSmart"))
(or *ez-mem:sapSortOrder* (setq *ez-mem:sapSortOrder* "ColTopDown"))
(or *ez-mem:sapClusterGap* (setq *ez-mem:sapClusterGap* 0.5))
(or *ez-mem:sapClusterGapY* (setq *ez-mem:sapClusterGapY* 0.5))

;; Macro Recorder Persistent Storage
(or *Erz_Macro_CommandList* (setq *Erz_Macro_CommandList* nil))
(or *Erz_Macro_Recording* (setq *Erz_Macro_Recording* nil))
(or *Erz_Macro_Reactor* (setq *Erz_Macro_Reactor* nil))

;; Config: Matching Tolerances (adaptive per drawing)
(or *ez-cfg:matchTol* (setq *ez-cfg:matchTol* 1.5))
(or *ez-cfg:vpMatchTol* (setq *ez-cfg:vpMatchTol* 5.0))

;; Internal Pools (Regex & Ray Probe)
(setq *ez:regexPool* nil)
(setq *ez:probeEnt* nil)
(setq *ez:probeVla* nil)
(setq *ez:tempPlotBox* nil)

;; ==============================================================================
;; [ SECTION 0.1: CONSTANTS & STRUCTURAL LAYER DEFINITIONS ]
;; ==============================================================================

(setq ez:K_MTEXT     "AcDbMText"
      ez:K_TEXT      "AcDbText"
      ez:K_VIEWPORT  "AcDbViewport"
      ez:K_LEADER    "AcDbLeader"
      ez:K_MLEADER   "AcDbMLeader"
      ez:K_INSERT    "AcDbBlockReference"
      ez:K_DIST_TOL  1e-4
      ez:K_RAY_LEN   1e6
      ez:K_DXF_PREC  16
)

;; Common Selection Set Filter for Text & Annotation Objects
(setq ez:K_TEXT_FILTER
  '((-4 . "<OR")
    (0 . "TEXT")
    (0 . "MTEXT")
    (0 . "LEADER")
    (0 . "MULTILEADER")
    (0 . "ATTDEF")
    (0 . "ATTRIB")
    (-4 . "OR>")
   )
)

(defun ez:EnsureLayer (layName aciColor) 
  ;; Membuat layer secara otomatis sesuai standar warna ACI jika belum ada
  (if (not (tblsearch "LAYER" layName)) 
    (entmakex 
      (list '(0 . "LAYER") 
            '(100 . "AcDbSymbolTableRecord")
            '(100 . "AcDbLayerTableRecord")
            (cons 2 layName)
            '(70 . 0)
            (cons 62 (if aciColor aciColor 7))
            '(6 . "Continuous")
      )
    )
  )
  layName
)

(defun ez:EnsureBridgeLayers () 
  ;; Standar Layer Jembatan sesuai konfigurasi pengguna
  (ez:EnsureLayer "Bracing Atas" 130)
  (ez:EnsureLayer "Bracing Bawah" 130)
  (ez:EnsureLayer "Cable" 70)
  (ez:EnsureLayer "Cross Girder" 170)
  (ez:EnsureLayer "LINK" 90)
  (ez:EnsureLayer "Pelat" 10)
  (ez:EnsureLayer "Perkerasan" 100)
  (ez:EnsureLayer "Rangka Utama" 30)
  (ez:EnsureLayer "Stringer" 210)
  (ez:EnsureLayer "Trotoar" 40)
)

;; ==============================================================================
;; [ SECTION 0.2: GLOBAL UTILITIES & BOUNDING BOX ACCESSORS ]
;; ==============================================================================

(defun ez:Log (msg kType) 
  (cond 
    ((= kType "H") (princ (strcat "\n>>>  " (strcase msg) "  <<<\n")))
    ((= kType "I") (princ (strcat "\n---  " msg)))
    ((= kType "E") (princ (strcat "\n!!!  " msg)))
    ((= kType "S") (princ (strcat "\n(OK) " msg)))
  )
)

(defun ez:SafePut (obj prop val) 
  (not 
    (vl-catch-all-error-p 
      (vl-catch-all-apply 'vlax-put-property (list obj prop val))
    )
  )
)

(defun ez:StrAny (v) 
  (if (= (type v) 'variant) (vlax-variant-value v) v)
)

(defun ez:Ensure3D (pt) 
  ;; Memastikan titik memiliki 3 komponen (X Y Z)
  (if pt 
    (list (float (car pt)) 
          (float (cadr pt))
          (if (caddr pt) (float (caddr pt)) 0.0)
    )
    '(0.0 0.0 0.0)
  )
)

(defun ez:Dist2D (p1 p2) 
  (if (and p1 p2) 
    (sqrt (+ (expt (- (car p1) (car p2)) 2) (expt (- (cadr p1) (cadr p2)) 2)))
    nil
  )
)

(defun ez:DegToRad (deg) 
  (* pi (/ (float deg) 180.0))
)

(defun ez:ShiftPt (pt dx dy dz) 
  (list (+ (car pt) dx) 
        (+ (cadr pt) dy) 
        (+ (if (caddr pt) (caddr pt) 0.0) dz)
  )
)

(defun ez:EntAppendProps (baseLst layer color)
  (if layer (setq baseLst (append baseLst (list (cons 8 layer)))))
  (if color (setq baseLst (append baseLst (list (cons 62 color)))))
  baseLst
)

;; Prompt & Input Utility Helpers with Default Fallback
(defun ez:GetIntDefault (prompt memSym minVal / curVal val)
  (setq curVal (eval memSym)
        val    (getint (strcat prompt " <" (itoa curVal) ">: "))
  )
  (if (and val (or (not minVal) (> val minVal)))
    (set memSym val)
    (setq val curVal)
  )
  val
)

(defun ez:GetDistDefault (prompt memSym minVal / curVal val)
  (setq curVal (eval memSym)
        val    (getdist (strcat prompt " <" (rtos curVal 2 2) ">: "))
  )
  (if (and val (or (not minVal) (> val minVal)))
    (set memSym val)
    (setq val curVal)
  )
  val
)

(defun ez:GetRealDefault (prompt memSym minVal / curVal val)
  (setq curVal (eval memSym)
        val    (getreal (strcat prompt " <" (rtos curVal 2 2) ">: "))
  )
  (if (and val (or (not minVal) (> val minVal)))
    (set memSym val)
    (setq val curVal)
  )
  val
)

(defun ez:GetKwordDefault (prompt memSym initKey defKey / choice)
  (initget initKey)
  (setq choice (getkword (strcat prompt " <" defKey ">: ")))
  (if (not choice) (setq choice defKey))
  (if memSym (set memSym choice))
  choice
)

;; Fast Bounding Box Coordinate Helpers: bBox = ((minX minY minZ) (maxX maxY maxZ))
(defun ez:BBoxMinX (b) (caar b))
(defun ez:BBoxMinY (b) (cadar b))
(defun ez:BBoxMinZ (b) (if (caddar b) (caddar b) 0.0))
(defun ez:BBoxMaxX (b) (caadr b))
(defun ez:BBoxMaxY (b) (cadadr b))
(defun ez:BBoxMaxZ (b) (if (caddr (cadr b)) (caddr (cadr b)) 0.0))
(defun ez:BBoxMidX (b) (* 0.5 (+ (caar b) (caadr b))))
(defun ez:BBoxMidY (b) (* 0.5 (+ (cadar b) (cadadr b))))

(defun ez:IsRealViewport (vlaObj / ent ed vpId) 
  (if (= (vla-get-ObjectName vlaObj) ez:K_VIEWPORT) 
    (progn 
      (setq ent  (vlax-vla-object->ename vlaObj)
            ed   (if ent (entget ent) nil)
            vpId (if ed (cdr (assoc 69 ed)) 0)
      )
      (> vpId 1)
    )
    nil
  )
)

(defun ez:GetLocation (o / bMi bMa t1 t2) 
  (cond 
    ((vlax-property-available-p o 'InsertionPoint)
     (vlax-safearray->list (vlax-variant-value (vla-get-InsertionPoint o)))
    )
    ((vlax-property-available-p o 'TextPosition)
     (vlax-safearray->list (vlax-variant-value (vla-get-TextPosition o)))
    )
    ((not 
       (vl-catch-all-error-p 
         (vl-catch-all-apply 'vla-GetBoundingBox (list o 'bMi 'bMa))
       )
     )
     (setq t1 (vlax-safearray->list 
                (if (= (type bMi) 'variant) (vlax-variant-value bMi) bMi)
              )
           t2 (vlax-safearray->list 
                (if (= (type bMa) 'variant) (vlax-variant-value bMa) bMa)
              )
     )
     (list (/ (+ (car t1) (car t2)) 2.0) (/ (+ (cadr t1) (cadr t2)) 2.0) 0.0)
    )
    (t nil)
  )
)

;; ==============================================================================
;; [ SECTION 0.3: COLLECTION HELPERS ]
;; ==============================================================================

(defun ez:GetSortedLayouts (ezDoc excludeModel / sysLays result) 
  (setq sysLays (vla-get-Layouts ezDoc)
        result  nil
  )
  (vlax-for lay sysLays 
    (if (or (not excludeModel) (/= (vla-get-name lay) "Model")) 
      (setq result (cons lay result))
    )
  )
  (vl-sort result '(lambda (a b) (< (vla-get-TabOrder a) (vla-get-TabOrder b))))
)

(defun ez:GetSortedLayoutNames (ezDoc / result) 
  (setq result nil)
  (vlax-for lay (vla-get-Layouts ezDoc) 
    (if (/= (vla-get-name lay) "Model") 
      (setq result (cons (list (vla-get-TabOrder lay) (vla-get-name lay)) result))
    )
  )
  (vl-sort result '(lambda (a b) (< (car a) (car b))))
)

;; ==============================================================================
;; [ SECTION 0.4: REGEX & PROBE POOL MANAGER ]
;; ==============================================================================

(defun ez:RegexCreate (pattern ignoreCase global / rgx) 
  (setq rgx (vlax-create-object "VBScript.RegExp"))
  (vlax-put-property rgx 'Pattern pattern)
  (vlax-put-property rgx 'IgnoreCase (if ignoreCase :vlax-true :vlax-false))
  (vlax-put-property rgx 'Global (if global :vlax-true :vlax-false))
  (setq *ez:regexPool* (cons rgx *ez:regexPool*))
  rgx
)

(defun ez:RegexRelease (rgx) 
  (if rgx 
    (progn 
      (setq *ez:regexPool* (vl-remove rgx *ez:regexPool*))
      (vl-catch-all-apply 'vlax-release-object (list rgx))
    )
  )
)

(defun ez:RegexReleaseAll () 
  (foreach rgx *ez:regexPool* 
    (if (and rgx (not (vlax-object-released-p rgx))) 
      (vl-catch-all-apply 'vlax-release-object (list rgx))
    )
  )
  (setq *ez:regexPool* nil)
)

(defun ez:ReleaseProbe () 
  ;; Membersihkan entitas probe sementara jika masih ada di database
  (if (and *ez:probeEnt* (entget *ez:probeEnt*)) 
    (entdel *ez:probeEnt*)
  )
  (setq *ez:probeEnt* nil
        *ez:probeVla* nil
  )
)

(defun ez:ReleaseTempPlotBox ()
  ;; Membersihkan kotak bounding box sementara (layer Defpoints) jika masih ada
  (if (and *ez:tempPlotBox* (entget *ez:tempPlotBox*))
    (entdel *ez:tempPlotBox*)
  )
  (setq *ez:tempPlotBox* nil)
)

;; ==============================================================================
;; [ SECTION 0.5: STANDARD ERROR HANDLER, LICENSE GATE & UNDO WRAPPER ]
;; ==============================================================================

(defun ez:EnsureLicense (featureName)
  (cond
    ((not ez:CheckLicense)
     (princ "\n[ERZYSH] Modul keamanan ErzyshRibbon.dll belum dimuat. Pasang bundle resmi untuk verifikasi lisensi.\n")
     nil
    )
    ((ez:CheckLicense featureName) T)
    (T nil)
  )
)

(defun ez:RunProtected (funcSym / *error* ezDoc oldCmd oldFd oldOsm oldBlip) 
  (if (or (= funcSym 'ez:RunMainMenu) (ez:EnsureLicense (vl-symbol-name funcSym)))
    (progn
      (setq ezDoc   (vla-get-ActiveDocument (vlax-get-acad-object))
            oldCmd  (getvar "CMDECHO")
            oldFd   (getvar "FILEDIA")
            oldOsm  (getvar "OSMODE")
            oldBlip (getvar "BLIPMODE")
      )
      (setvar "CMDECHO" 0)
      (vla-StartUndoMark ezDoc)

      (defun *error* (msg) 
        (ez:ReleaseProbe)
        (ez:ReleaseTempPlotBox)
        (ez:RegexReleaseAll)
        (if oldCmd (setvar "CMDECHO" oldCmd))
        (if oldFd (setvar "FILEDIA" oldFd))
        (if oldOsm (setvar "OSMODE" oldOsm))
        (if oldBlip (setvar "BLIPMODE" oldBlip))
        (vl-catch-all-apply 'vla-EndUndoMark (list ezDoc))
        (if (and msg (not (wcmatch (strcase msg) "*BREAK*,*CANCEL*,*EXIT*,*ABORT*"))) 
          (princ (strcat "\n!!! Error: " msg))
        )
        (princ)
      )

      (apply funcSym (list ezDoc))
      (ez:ReleaseProbe)
      (ez:ReleaseTempPlotBox)
      (ez:RegexReleaseAll)
      (vla-EndUndoMark ezDoc)
      (setvar "CMDECHO" oldCmd)
      (setvar "FILEDIA" oldFd)
      (if oldOsm (setvar "OSMODE" oldOsm))
      (if oldBlip (setvar "BLIPMODE" oldBlip))
    )
  )
  (princ)
)

;; ==============================================================================
;; [ SECTION 0.6: TEXT HELPERS ]
;; ==============================================================================

(defun ez:TruncateStr (s maxLen) 
  (if (> (strlen s) maxLen) 
    (strcat (substr s 1 maxLen) "...")
    s
  )
)

(defun ez:StripMTextFormat (txt / _rgx) 
  (setq _rgx (ez:RegexCreate "\\\\[^P\\\\{}][^;]*;|\\\\[oOlL~]|[{}]" T T))
  (setq txt (vlax-invoke _rgx 'Replace txt ""))
  (vlax-put-property _rgx 'Pattern "\\\\P")
  (setq txt (vlax-invoke _rgx 'Replace txt "\n"))
  (ez:RegexRelease _rgx)
  txt
)

(defun ez:ResolveAnnotation (obj / annObj)
  (if (and (= (vla-get-ObjectName obj) ez:K_LEADER)
           (vlax-property-available-p obj 'Annotation)
           (not (vl-catch-all-error-p
                  (setq annObj (vl-catch-all-apply 'vla-get-Annotation (list obj)))))
           annObj)
    annObj
    obj
  )
)

(defun ez:GetEffectiveText (obj / txt ovr)
  (setq obj (ez:ResolveAnnotation obj)
        txt "")
  (if (vlax-property-available-p obj 'TextOverride)
    (setq ovr (vlax-get-property obj 'TextOverride)
          txt (if (and ovr (/= ovr "")) ovr ""))
  )
  (if (= txt "")
    (if (vlax-property-available-p obj 'TextString)
      (setq txt (vlax-get-property obj 'TextString))
    )
  )
  (if (not txt) (setq txt ""))
  txt
)

(defun ez:SetEffectiveText (obj newTxt / setAny)
  (setq obj (ez:ResolveAnnotation obj)
        setAny nil)
  (if (vlax-property-available-p obj 'TextString)
    (setq setAny (ez:SafePut obj 'TextString newTxt))
  )
  (if (and (vlax-property-available-p obj 'TextOverride)
           (/= (vla-get-TextOverride obj) ""))
    (setq setAny (or (ez:SafePut obj 'TextOverride newTxt) setAny))
  )
  setAny
)

(defun ez:GetTextFromObj (obj / targetObj) 
  (setq targetObj (ez:ResolveAnnotation obj))
  (if targetObj 
    (list targetObj (vla-get-ObjectName targetObj) (ez:GetEffectiveText targetObj))
    nil
  )
)

(defun ez:ProcessReplacement (rep isMText / result) 
  (setq result rep)
  (while (vl-string-search "\\n" result) 
    (setq result (vl-string-subst (if isMText "\\P" " ") "\\n" result))
  )
  result
)

;; ==============================================================================
;; [ SECTION 1: CORE ENGINE — BULK SYNCHRONIZER (EZB) ]
;; ==============================================================================

(defun ez:RunBulk (ezDoc / srcObjEnt sObj sType sPt oStr inputStr cMode confirm 
                   tOrder tCnt processedLays limit_n layList foundInLayout trgChild 
                   trgPt
                  ) 
  (ez:Log "BULK TEXT SYNCHRONIZER ACROSS LAYOUTS (EZB)" "H")
  (princ "\n  (INFO) Menyalin isi teks ke posisi koordinat yang sama di semua Layout berikutnya.")
  (setq srcObjEnt (car (entsel "\n 1.) Klik Teks Acuan (Anchor Text) pada Layout ini: ")))
  (if srcObjEnt 
    (progn 
      (setq sObj  (vlax-ename->vla-object srcObjEnt)
            sType (vla-get-ObjectName sObj)
            sPt   (ez:GetLocation sObj)
            oStr  (if (vlax-property-available-p sObj 'TextString) 
                    (vla-get-TextString sObj)
                    ""
                  )
      )
      (ez:Log (strcat "Teks Acuan Terdeteksi -> '" oStr "'") "I")

      (setq inputStr (getstring T 
                                "\n 2.) Ketik Teks Baru (ENTER = pakai teks asli, '\\n' = baris baru): "
                     )
      )
      (if (or (not inputStr) (= inputStr "")) (setq inputStr oStr))

      (setq cMode (if (= sType ez:K_MTEXT) "\\P" " "))
      (while (vl-string-search "\\n" inputStr) 
        (setq inputStr (vl-string-subst cMode "\\n" inputStr))
      )
      (ez:SafePut sObj 'TextString inputStr)

      (initget "All Limit No")
      (princ "\n     Opsi Jangkauan: All = Semua Layout Setelah Ini | Limit = Batasi Jumlah | No = Hanya Layout Ini")
      (setq confirm (getkword "\n 3.) Jangkauan Sinkronisasi [All/Limit/No] <All>: "))
      (if (not confirm) (setq confirm "All"))

      (if (/= confirm "No") 
        (progn 
          (setq tOrder        (vla-get-TabOrder (vla-get-ActiveLayout ezDoc))
                tCnt          0
                processedLays 0
          )
          (if (= confirm "Limit") 
            (setq limit_n (getint "\n     Masukkan jumlah layout setelah ini yang ingin di-sync: "))
            (setq limit_n 9999)
          )
          (if (not limit_n) (setq limit_n 9999))

          (setq layList (ez:GetSortedLayouts ezDoc T))
          (princ "\n( ... Menyinkronkan Teks Antar-Layout ... )")

          (foreach tLayout layList 
            (if 
              (and (> (vla-get-TabOrder tLayout) tOrder) 
                   (< processedLays limit_n)
              )
              (progn 
                (setq foundInLayout nil)
                (vlax-for trgChild (vla-get-Block tLayout) 
                  (if 
                    (and (= (vla-get-ObjectName trgChild) sType) 
                         (setq trgPt (ez:GetLocation trgChild))
                         (<= (ez:Dist2D sPt trgPt) *ez-cfg:matchTol*)
                    )
                    (progn 
                      (ez:SafePut trgChild 'TextString inputStr)
                      (setq tCnt          (1+ tCnt)
                            foundInLayout T
                      )
                    )
                  )
                )
                (if foundInLayout (setq processedLays (1+ processedLays)))
              )
            )
          )
          (ez:Log 
            (strcat "Sinkronisasi Selesai! " 
                    (itoa processedLays)
                    " Layout ("
                    (itoa tCnt)
                    " Teks) diperbarui."
            )
            "S"
          )
        )
        (ez:Log 
          "Teks pada layout aktif diperbarui (sinkronisasi ke layout lain dilewati)."
          "I"
        )
      )
    )
    (ez:Log "Batal: Tidak ada teks acuan yang dipilih." "E")
  )
)

;; ==============================================================================
;; [ SECTION 1.1: CORE ENGINE — PAGE GENERATOR (EZP) ]
;; ==============================================================================

(defun ez:RunPage (ezDoc / pageMode tot_pg crt_pg cur_var max_var leftEnt rightEnt 
                   pass_on loSet trgI tabX t_tab ent1 sObj1 sType1 sPt1 ent2 sObj2 
                   sType2 sPt2 targetLayName layList tOrder stopFlag found1 processed 
                   trgPt trgChild
                  ) 
  (ez:Log "LAYOUT PAGE NUMBERING ENGINE (EZP)" "H")
  (princ "\n  (INFO) Menomori halaman etiket (misal: Hal 1 dari 10) secara otomatis atau manual.")
  (initget "Manual Auto")
  (princ "\n     Opsi Mode: Auto = Otomatis Semua Layout | Manual = Klik Teks Satu-Satu")
  (setq pageMode (getkword "\n 1.) Pilih Mode Penomoran [Manual/Auto] <Auto>: "))
  (if (not pageMode) (setq pageMode "Auto"))

  (setq tot_pg (ez:GetIntDefault "\n 2.) Masukkan Total Halaman Maksimum (Y pada 'X dari Y')" '*ez-mem:total* 0)
        crt_pg (ez:GetIntDefault "\n 3.) Mulai dari Nomor Halaman Berapa (X awal)" '*ez-mem:start* 0)
  )

  (setq cur_var *ez-mem:start*
        max_var *ez-mem:total*
  )

  (if (= pageMode "Manual") 
    (progn 
      (ez:Log "MODE MANUAL DIAKTIFKAN" "I")
      (while (<= cur_var max_var) 
        (princ 
          (strcat "\n~~~ Halaman (" (itoa cur_var) " / " (itoa max_var) ") ~~~ ")
        )
        (if 
          (and 
            (setq leftEnt (car (nentsel "\n  (a) Klik Teks Nomor Halaman Aktif (Current Page): ")))
            (ez:SafePut 
              (vlax-ename->vla-object leftEnt)
              'TextString
              (itoa cur_var)
            )
            (setq rightEnt (car (nentsel "\n  (b) Klik Teks Total Halaman (Max Page): ")))
            (ez:SafePut 
              (vlax-ename->vla-object rightEnt)
              'TextString
              (itoa max_var)
            )
          )
          (progn 
            (setq cur_var        (1+ cur_var)
                  *ez-mem:start* cur_var
            )
            (if (<= cur_var max_var) 
              (progn 
                (initget "Yes No")
                (setq pass_on (getkword "\n  Pindah ke tab Layout berikutnya? [Yes/No] <Yes>: "))
                (if (/= pass_on "No") 
                  (progn 
                    (setq loSet (vla-get-Layouts ezDoc)
                          trgI  (1+ (vla-get-TabOrder (vla-get-ActiveLayout ezDoc)))
                          tabX  nil
                    )
                    (vlax-for t_tab loSet 
                      (if (= (vla-get-TabOrder t_tab) trgI) 
                        (setq tabX (vla-get-Name t_tab))
                      )
                    )
                    (if tabX 
                      (setvar "CTAB" tabX)
                      (ez:Log "Sudah berada di tab Layout terakhir." "I")
                    )
                  )
                )
              )
            )
          )
          (progn (ez:Log "Mode manual dihentikan." "I") 
                 (setq cur_var (+ max_var 2))
          )
        )
      )
    )
    (progn 
      (ez:Log "MODE AUTO DIAKTIFKAN" "I")
      (setq ent1 (car (entsel "\n 4.) Klik Teks Acuan 'Nomor Halaman Aktif' (X): ")))
      (if ent1 
        (progn 
          (setq sObj1  (vlax-ename->vla-object ent1)
                sType1 (vla-get-ObjectName sObj1)
                sPt1   (ez:GetLocation sObj1)
          )
          (setq ent2 (car (entsel "\n 5.) Klik Teks Acuan 'Total Halaman' (Y) (atau tekan ENTER untuk lewati): ")))
          (if ent2 
            (setq sObj2  (vlax-ename->vla-object ent2)
                  sType2 (vla-get-ObjectName sObj2)
                  sPt2   (ez:GetLocation sObj2)
            )
            (setq sObj2 nil
                  sPt2  nil
            )
          )

          (setq targetLayName (getstring T 
                                         "\n 6.) Ketik Nama Layout Terakhir untuk Berhenti (ENTER = 'All' sampai habis) <All>: "
                              )
          )
          (if (or (not targetLayName) (= targetLayName "")) 
            (setq targetLayName "All")
          )

          (setq tOrder    (vla-get-TabOrder (vla-get-ActiveLayout ezDoc))
                layList   (ez:GetSortedLayouts ezDoc T)
                processed 0
                stopFlag  nil
          )
          (princ "\n( ... Menomori Halaman Layout Secara Otomatis ... )")

          (foreach tLayout layList 
            (if 
              (and (>= (vla-get-TabOrder tLayout) tOrder) 
                   (not stopFlag)
                   (<= cur_var max_var)
              )
              (progn 
                (setq found1 nil)
                (vlax-for trgChild (vla-get-Block tLayout) 
                  (if 
                    (and (= (vla-get-ObjectName trgChild) sType1) 
                         (setq trgPt (ez:GetLocation trgChild))
                         (<= (ez:Dist2D sPt1 trgPt) *ez-cfg:matchTol*)
                    )
                    (progn 
                      (ez:SafePut trgChild 'TextString (itoa cur_var))
                      (setq found1 T)
                    )
                  )
                  (if 
                    (and sPt2 
                         (= (vla-get-ObjectName trgChild) sType2)
                         (setq trgPt (ez:GetLocation trgChild))
                         (<= (ez:Dist2D sPt2 trgPt) *ez-cfg:matchTol*)
                    )
                    (ez:SafePut trgChild 'TextString (itoa max_var))
                  )
                )
                (if found1 
                  (progn 
                    (setq cur_var   (1+ cur_var)
                          processed (1+ processed)
                    )
                    (if 
                      (= (strcase (vla-get-name tLayout)) (strcase targetLayName))
                      (setq stopFlag T)
                    )
                  )
                )
              )
            )
          )
          (setq *ez-mem:start* cur_var)
          (ez:Log 
            (strcat "Auto-Page Selesai! " 
                    (itoa processed)
                    " Layout berhasil dinomori."
            )
            "S"
          )
        )
        (ez:Log "Batal: Teks acuan Nomor Halaman Aktif tidak dipilih." "E")
      )
    )
  )
)

;; ==============================================================================
;; [ SECTION 1.2: CORE ENGINE — STRING AUTO-INCREMENT ]
;; ==============================================================================

(defun ez:AutoIncStr (str / _rgx res match baseStr numStr endStr) 
  (setq _rgx (ez:RegexCreate "^(.*?)(\\d+)(\\s*)$" nil nil))
  (if 
    (not 
      (vl-catch-all-error-p 
        (setq res (vl-catch-all-apply 'vlax-invoke (list _rgx 'Execute str)))
      )
    )
    (if (> (vlax-get-property res 'Count) 0) 
      (progn 
        (setq match   (vlax-get-property res 'Item 0)
              baseStr (ez:StrAny 
                        (vlax-get-property (vlax-get-property match 'SubMatches) 
                                           'Item
                                           0
                        )
                      )
              numStr  (ez:StrAny 
                        (vlax-get-property (vlax-get-property match 'SubMatches) 
                                           'Item
                                           1
                        )
                      )
              endStr  (ez:StrAny 
                        (vlax-get-property (vlax-get-property match 'SubMatches) 
                                           'Item
                                           2
                        )
                      )
              str     (strcat baseStr (itoa (1+ (atoi numStr))) endStr)
        )
      )
    )
  )
  (ez:RegexRelease _rgx)
  str
)

;; ==============================================================================
;; [ SECTION 1.3: CORE ENGINE — LAYOUT SUB-FUNCTIONS ]
;; ==============================================================================

(defun ez:CalcBoxCenter (vlaEnt / minPt maxPt pt1 pt2) 
  (vla-getboundingbox vlaEnt 'minPt 'maxPt)
  (setq pt1 (vlax-safearray->list minPt)
        pt2 (vlax-safearray->list maxPt)
  )
  (list 
    (/ (+ (car pt1) (car pt2)) 2.0)
    (/ (+ (cadr pt1) (cadr pt2)) 2.0)
    pt1
    pt2
  )
)

(defun ez:FindViewportByLocation (layoutObj targetPt tolerance / result trgChild 
                                  trgPt
                                 ) 
  (setq result nil)
  (vlax-for trgChild (vla-get-Block layoutObj) 
    (if 
      (and (ez:IsRealViewport trgChild) 
           (setq trgPt (ez:GetLocation trgChild))
           (<= (ez:Dist2D targetPt trgPt) tolerance)
      )
      (setq result trgChild)
    )
  )
  result
)

(defun ez:CalcViewportHeight (vlaVp modW modH / vpH vpW vpRatio modRatio) 
  (setq vpH      (vla-get-Height vlaVp)
        vpW      (vla-get-Width vlaVp)
        vpRatio  (/ vpW (max 1e-4 vpH))
        modRatio (/ modW (max 1e-4 modH))
  )
  (if (> modRatio vpRatio) (/ modW vpRatio) modH)
)

(defun ez:InjectViewportDXF (vlaVp Cx Cy vHeight / vpEntName ed trgPtWCS Xt Yt dcsX 
                             dcsY
                            ) 
  (setq vpEntName (vlax-vla-object->ename vlaVp))
  (vl-catch-all-apply 'vla-put-DisplayLocked (list vlaVp :vlax-false))
  (vla-Update vlaVp)

  (setq ed       (entget vpEntName)
        trgPtWCS (assoc 17 ed)
        Xt       (if trgPtWCS (cadr trgPtWCS) 0.0)
        Yt       (if trgPtWCS (caddr trgPtWCS) 0.0)
        dcsX     (- Cx Xt)
        dcsY     (- Cy Yt)
  )

  (if (assoc 12 ed) 
    (setq ed (subst (list 12 (float dcsX) (float dcsY)) (assoc 12 ed) ed))
    (setq ed (append ed (list (list 12 (float dcsX) (float dcsY)))))
  )
  (if (assoc 45 ed) 
    (setq ed (subst (cons 45 (float vHeight)) (assoc 45 ed) ed))
    (setq ed (append ed (list (cons 45 (float vHeight)))))
  )

  (if (entmod ed) 
    (progn (entupd vpEntName) (vla-Update vlaVp) T)
    nil
  )
)

(defun ez:FallbackZoom (layoutName pt1 pt2 vlaVp) 
  (setvar "CTAB" layoutName)
  (command "_.mspace")
  (command "_.zoom" "_window" pt1 pt2)
  (command "_.pspace")
  (vl-catch-all-apply 'vla-put-DisplayLocked (list vlaVp :vlax-true))
  (setvar "CTAB" "Model")
)

;; ==============================================================================
;; [ SECTION 1.4: CORE ENGINE — LAYOUT CREATION (EZL) ]
;; ==============================================================================

(defun ez:RunLayout (ezDoc / loopActive loopCount dcl_file f dcl_id sel vlaEnt 
                     boxInfo Cx Cy pt1 pt2 sortedLayouts lastLayoutName savedIndex i 
                     newName posIndex targetTabOrder newLayoutObj vlaVp modW modH 
                     vHeight_final vpSel dclRes
                    ) 
  (ez:Log "SMART AUTOLAYOUT GENERATOR LOOP (EZL)" "H")
  (princ "\n  (INFO) Klik kotak batas gambar di Model Space untuk membuat Layout baru + Auto-Zoom Viewport.")

  (setq dcl_file (vl-filename-mktemp "erz_layout.dcl"))
  (setq f (open dcl_file "w"))
  (write-line "erz_layout : dialog { label = \"Erzysh Smart AutoLayout Loop (EZL)\";" 
              f
  )
  (write-line "  : edit_box { key = \"lo_name\"; label = \"Nama Layout Baru:\"; edit_width = 32; allow_accept = true; }" 
              f
  )
  (write-line "  : popup_list { key = \"lo_pos\"; label = \"Sisipkan Sebelum:\"; edit_width = 32; }" 
              f
  )
  (write-line "  spacer; ok_cancel; }" f)
  (close f)

  (setq dcl_id (load_dialog dcl_file))
  (if (< dcl_id 0) 
    (progn (ez:Log "DCL gagal dimuat." "E") (vl-file-delete dcl_file) (exit))
  )

  (setq loopActive T
        loopCount  0
  )
  (if (not *Erz_LastVpPt*) (setq *Erz_LastVpPt* nil))

  (while loopActive 
    (if (/= (getvar "CTAB") "Model") (setvar "CTAB" "Model"))
    (setq sel (entsel "\n(LOOP EZL) Klik Garis Kotak/Frame Gambar di Model Space (atau tekan ESC/ENTER untuk selesai): "))

    (if sel 
      (progn 
        (if (> loopCount 0) 
          (setq *Erz_LastLayoutName* (ez:AutoIncStr *Erz_LastLayoutName*))
        )

        (setq vlaEnt  (vlax-ename->vla-object (car sel))
              boxInfo (ez:CalcBoxCenter vlaEnt)
              Cx      (nth 0 boxInfo)
              Cy      (nth 1 boxInfo)
              pt1     (nth 2 boxInfo)
              pt2     (nth 3 boxInfo)
              modW    (abs (- (car pt2) (car pt1)))
              modH    (abs (- (cadr pt2) (cadr pt1)))
        )

        (setq sortedLayouts  (ez:GetSortedLayoutNames ezDoc)
              lastLayoutName (cadar (reverse sortedLayouts))
        )

        (setq savedIndex (length sortedLayouts)
              i          0
        )
        (foreach lo sortedLayouts 
          (if (= (cadr lo) *Erz_LastTargetTabName*) (setq savedIndex i))
          (setq i (1+ i))
        )
        (setq *Erz_LastPosIndex* (itoa savedIndex))

        (if (new_dialog "erz_layout" dcl_id) 
          (progn 
            (start_list "lo_pos")
            (mapcar '(lambda (x) (add_list (cadr x))) sortedLayouts)
            (add_list " < Di Akhir Layout > ")
            (end_list)

            (set_tile "lo_name" *Erz_LastLayoutName*)
            (set_tile "lo_pos" *Erz_LastPosIndex*)

            (action_tile "cancel" "(done_dialog 0)")
            (action_tile "accept" 
                         "(setq *Erz_LastLayoutName* (get_tile \"lo_name\") *Erz_LastPosIndex* (get_tile \"lo_pos\")) (done_dialog 1)"
            )

            (setq dclRes (start_dialog))
            (if (= dclRes 1) 
              (progn 
                (setq newName  *Erz_LastLayoutName*
                      posIndex (atoi *Erz_LastPosIndex*)
                )
                (if (< posIndex (length sortedLayouts)) 
                  (setq targetTabOrder          (car (nth posIndex sortedLayouts))
                        *Erz_LastTargetTabName* (cadr (nth posIndex sortedLayouts))
                  )
                  (setq targetTabOrder          (1+ (car (last sortedLayouts)))
                        *Erz_LastTargetTabName* "< Di Akhir Layout >"
                  )
                )

                (if 
                  (vl-catch-all-error-p 
                    (vl-catch-all-apply 'vla-item 
                                        (list (vla-get-Layouts ezDoc) newName)
                    )
                  )
                  (progn 
                    (command "_.layout" "_copy" lastLayoutName newName)
                    (setq newLayoutObj (vla-item (vla-get-Layouts ezDoc) newName))
                    (vla-put-TabOrder newLayoutObj targetTabOrder)

                    (setq vlaVp (if *Erz_LastVpPt* 
                                  (ez:FindViewportByLocation 
                                    newLayoutObj
                                    *Erz_LastVpPt*
                                    *ez-cfg:vpMatchTol*
                                  )
                                  nil
                                )
                    )

                    (if (not vlaVp) 
                      (progn 
                        (setvar "CTAB" newName)
                        (setq vpSel nil)
                        (while 
                          (and (not vlaVp) 
                               (setq vpSel (entsel "\n(Setup 1x) Klik Garis Tepi (Border) Viewport target di Layout ini: "))
                          )
                          (if 
                            (ez:IsRealViewport 
                              (vlax-ename->vla-object (car vpSel))
                            )
                            (progn 
                              (setq vlaVp (vlax-ename->vla-object (car vpSel)))
                              (setq *Erz_LastVpPt* (ez:GetLocation vlaVp))
                            )
                            (princ "\n(!) Objek bukan Viewport! Silakan klik garis tepi Viewport.")
                          )
                        )
                        (setvar "CTAB" "Model")
                      )
                    )

                    (if vlaVp 
                      (progn 
                        (setq vHeight_final (ez:CalcViewportHeight vlaVp modW modH))
                        (if (ez:InjectViewportDXF vlaVp Cx Cy vHeight_final) 
                          (progn 
                            (vl-catch-all-apply 'vla-put-DisplayLocked 
                                                (list vlaVp :vlax-true)
                            )
                            (ez:Log 
                              (strcat "Layout '" 
                                      newName
                                      "' berhasil dibuat & di-zoom! (Silent DXF)"
                              )
                              "S"
                            )
                          )
                          (progn 
                            (ez:Log 
                              "DXF gagal, menjalankan Fallback Zoom Window..."
                              "I"
                            )
                            (ez:FallbackZoom newName pt1 pt2 vlaVp)
                            (ez:Log 
                              (strcat "Layout '" newName "' selesai via Fallback.")
                              "S"
                            )
                          )
                        )
                      )
                      (ez:Log "Pengaturan Viewport dilewati." "I")
                    )
                    (setq loopCount (1+ loopCount))
                  )
                  (ez:Log (strcat "Layout '" newName "' sudah ada! Dilewati.") "E")
                )
              )
              (setq loopActive nil)
            )
          )
          (progn (ez:Log "Dialog DCL gagal dibuka." "E") (setq loopActive nil))
        )
      )
      (setq loopActive nil)
    )
  )

  (unload_dialog dcl_id)
  (vl-file-delete dcl_file)
  (if (/= (getvar "CTAB") "Model") (setvar "CTAB" "Model"))
  (ez:Log 
    (strcat "Sesi EZL Selesai! Total " 
            (itoa loopCount)
            " Layout baru berhasil dibuat."
    )
    "S"
  )
)

;; ==============================================================================
;; [ SECTION 1.5: CORE ENGINE — TITLE SYNC (EZT) ]
;; ==============================================================================

(defun ez:ApplyTitleToText (targetTextEnt masterStr _EZRegex / nodeBase nodeTxt 
                            exeRgx logicReplaced mSub
                           ) 
  (setq nodeBase (ez:ResolveAnnotation (vlax-ename->vla-object targetTextEnt))
        nodeTxt  (ez:GetEffectiveText nodeBase)
  )
  (if (and nodeTxt (/= nodeTxt "")) 
    (progn 
      (setq exeRgx (vlax-invoke _EZRegex 'Execute nodeTxt))
      (if (> (vlax-get-property exeRgx 'Count) 0) 
        (setq mSub          (vlax-get-property 
                              (vlax-get-property exeRgx 'Item 0)
                              'SubMatches
                            )
              logicReplaced (strcat 
                              (ez:StrAny (vlax-get-property mSub 'Item 0))
                              masterStr
                              (ez:StrAny (vlax-get-property mSub 'Item 2))
                            )
        )
        (setq logicReplaced masterStr)
      )
      (ez:SetEffectiveText nodeBase logicReplaced)
      T
    )
    nil
  )
)

(defun ez:RunTitle (ezDoc / masterStr _EZRegex target-pick) 
  (ez:Log "LAYOUT TITLE SYNCHRONIZER (EZT)" "H")
  (setq masterStr (strcase (getvar "CTAB")))
  (ez:Log (strcat "Nama Tab Layout Aktif -> '" masterStr "'") "I")

  (setq _EZRegex (ez:RegexCreate "^((?:[\\{\\s]*\\\\[^;]+;)+)(.*?)(\\}*)$" T nil))

  (while (setq target-pick (car (entsel "\nKlik Teks/MText/MLeader yang akan diisi Nama Layout (ENTER/ESC = selesai): "))) 
    (if (ez:ApplyTitleToText target-pick masterStr _EZRegex) 
      (ez:Log (strcat "Teks berhasil diubah menjadi '" masterStr "'.") "S")
      (ez:Log "Objek yang dipilih bukan teks yang valid." "E")
    )
  )
  (ez:RegexRelease _EZRegex)
)

;; ==============================================================================
;; [ SECTION 1.6: CORE ENGINE — SCALE SYNC (EZS) ]
;; ==============================================================================

(defun ez:UnitToMM (uStr / u) 
  (setq u (strcase (if uStr uStr "MM")))
  (cond 
    ((= u "MM") 1.0)
    ((= u "CM") 10.0)
    ((= u "DM") 100.0)
    ((= u "M") 1000.0)
    ((= u "KM") 1000000.0)
    ((= u "IN") 25.4)
    ((= u "FT") 304.8)
    (T 1.0)
  )
)

(defun ez:FormatScaleDenom (val / rounded s) 
  (if (<= val 0.0) 
    "0"
    (progn 
      (setq rounded (fix (+ val 0.5)))
      (if (and (>= val 1.0) (< (abs (- val rounded)) 0.05)) 
        (rtos val 2 0)
        (progn 
          (setq s (vl-string-right-trim "0" (rtos val 2 2)))
          (vl-string-right-trim "." s)
        )
      )
    )
  )
)

(defun ez:ApplyScaleToText (masterStr targetTextEnt _EZRegex / nodeBase nodeTxt 
                            exeRgx match0 logicReplaced
                           ) 
  (setq nodeBase (ez:ResolveAnnotation (vlax-ename->vla-object targetTextEnt))
        nodeTxt  (ez:GetEffectiveText nodeBase)
  )
  (if (and nodeTxt (/= nodeTxt "")) 
    (progn 
      (setq exeRgx (vlax-invoke _EZRegex 'Execute nodeTxt))
      (if (> (vlax-get-property exeRgx 'Count) 0) 
        (progn 
          (setq match0        (vlax-get-property exeRgx 'Item 0)
                logicReplaced (vl-string-subst 
                                (strcat 
                                  (ez:StrAny 
                                    (vlax-get-property 
                                      (vlax-get-property match0 'SubMatches)
                                      'Item
                                      0
                                    )
                                  )
                                  masterStr
                                )
                                (ez:StrAny (vlax-get-property match0 'Value))
                                nodeTxt
                              )
          )
          (ez:SetEffectiveText nodeBase logicReplaced)
          T
        )
        nil
      )
    )
    nil
  )
)

(defun ez:RunScale (ezDoc / inUnit outUnit trObjV cVp rawScale scaleVal masterStr 
                    _EZRegex target-pick
                   ) 
  (ez:Log "VIEWPORT SCALE INJECTOR (EZS)" "H")
  (princ "\n  (INFO) Membaca skala dari Viewport dan memperbarui angka skala '1:XX' pada teks judul.")
  (setq inUnit  (ez:GetKwordDefault 
                  "\n 1.) Satuan Gambar di Model Space (Input) [M/Cm/MM]"
                  '*ez-mem:scaleInUnit*
                  "M Cm MM"
                  *ez-mem:scaleInUnit*
                )
        outUnit (ez:GetKwordDefault 
                  "\n 2.) Satuan Kertas/Etiket di Layout (Output) [M/Cm/MM]"
                  '*ez-mem:scaleOutUnit*
                  "M Cm MM"
                  *ez-mem:scaleOutUnit*
                )
  )
  (while 
    (not 
      (and (setq trObjV (car (entsel "\n 3.) Klik Garis Tepi (Border) Viewport sumber skala: "))) 
           (ez:IsRealViewport (setq cVp (vlax-ename->vla-object trObjV)))
      )
    )
    (princ "\n(!) Objek bukan Viewport valid! Klik tepat pada garis tepi Viewport.")
  )
  (setq rawScale  (vla-get-CustomScale cVp)
        scaleVal  (if (and rawScale (> rawScale 1e-12)) 
                    (/ (ez:UnitToMM inUnit) (* (ez:UnitToMM outUnit) rawScale))
                    0.0
                  )
        masterStr (ez:FormatScaleDenom scaleVal)
  )
  (ez:Log 
    (strcat "Skala Terdeteksi (" 
            inUnit
            " -> "
            outUnit
            ", CustomScale="
            (rtos rawScale 2 4)
            ") -> 1:"
            masterStr
    )
    "I"
  )
  (setq _EZRegex (ez:RegexCreate "(\\d+[\\s~]*:[\\s~]*)(\\d+(?:\\.\\d+)?)" T nil))

  (while (setq target-pick (car (entsel "\n 4.) Klik Teks yang memiliki format '1:XX' (ENTER/ESC = selesai): "))) 
    (if (ez:ApplyScaleToText masterStr target-pick _EZRegex) 
      (ez:Log "Skala berhasil diinjeksikan ke teks." "S")
      (ez:Log 
        "Gagal! Pastikan teks mengandung pola skala seperti '1:100' atau '1 : 50'."
        "E"
      )
    )
  )
  (ez:RegexRelease _EZRegex)
)

;; ==============================================================================
;; [ SECTION 2: REGEX REPLACE ENGINE (EZR) ]
;; ==============================================================================

(defun ez:ReplacePreserveStyle (userRegex fmtRgx txt replacement / exeRgx cnt i m 
                                startPos endPos segments lastEnd result ownFmt
                               ) 
  (if (not fmtRgx) 
    (setq fmtRgx (ez:RegexCreate "\\\\[^P\\\\{}][^;]*;|\\\\[oOlL~]|[{}]" T T)
          ownFmt T
    )
  )
  (setq exeRgx   (vlax-invoke fmtRgx 'Execute txt)
        cnt      (vlax-get-property exeRgx 'Count)
        segments nil
        lastEnd  0
  )

  (if (> cnt 0) 
    (progn 
      (setq i 0)
      (while (< i cnt) 
        (setq m        (vlax-get-property exeRgx 'Item i)
              startPos (ez:StrAny (vlax-get-property m 'FirstIndex))
              endPos   (+ startPos (ez:StrAny (vlax-get-property m 'Length)))
        )
        (if (> startPos lastEnd) 
          (setq segments (cons 
                           (list "content" 
                                 (substr txt (1+ lastEnd) (- startPos lastEnd))
                           )
                           segments
                         )
          )
        )
        (setq segments (cons 
                         (list "format" (ez:StrAny (vlax-get-property m 'Value)))
                         segments
                       )
              lastEnd  endPos
              i        (1+ i)
        )
      )
      (if (< lastEnd (strlen txt)) 
        (setq segments (cons (list "content" (substr txt (1+ lastEnd))) segments))
      )
      (setq segments (reverse segments)
            result   ""
      )
      (foreach seg segments 
        (if (= (car seg) "content") 
          (setq result (strcat result 
                               (vlax-invoke userRegex 
                                            'Replace
                                            (cadr seg)
                                            replacement
                               )
                       )
          )
          (setq result (strcat result (cadr seg)))
        )
      )
      (if ownFmt (ez:RegexRelease fmtRgx))
      result
    )
    (progn 
      (if ownFmt (ez:RegexRelease fmtRgx))
      (vlax-invoke userRegex 'Replace txt replacement)
    )
  )
)

(defun ez:RunReplace (ezDoc / pattern replacement caseMode globalMode styleMode 
                      scopeMode ss i ent objResult obj objType txt newTxt matchCount 
                      _EZRegex _fmtRgx processedRep isMText applyChanges 
                      pendingChanges cleanRgx
                     ) 
  (ez:Log "REGEX FIND & REPLACE ENGINE (EZR)" "H")

  (setq pattern (getstring T 
                           "\n 1.) Masukkan Regex Pattern Pencarian (contoh: \\d+ atau (.+?)): "
                )
  )
  (if (and pattern (/= pattern "")) 
    (progn 
      (setq replacement (getstring T 
                                   "\n 2.) Masukkan Teks Pengganti ($1-$9 = grup, $& = seluruh match, \\n = baris baru): "
                        )
      )

      (initget "Yes No")
      (setq caseMode (getkword "\n 3.) Abaikan Huruf Besar/Kecil (Case Insensitive)? [Yes/No] <Yes>: "))
      (if (not caseMode) (setq caseMode "Yes"))

      (initget "All First")
      (princ "\n     Opsi: All = Ganti Semua Kemunculan | First = Hanya Kemunculan Pertama")
      (setq globalMode (getkword "\n 4.) Lingkup Penggantian per Teks [All/First] <All>: "))
      (if (not globalMode) (setq globalMode "All"))

      (initget "Raw Preserve")
      (princ "\n     Opsi Format: Preserve = Jaga kode Font/Warna MText | Raw = Ganti Mentah")
      (setq styleMode (getkword "\n 5.) Mode Format MText [Raw/Preserve] <Preserve>: "))
      (if (not styleMode) (setq styleMode "Preserve"))

      (initget "Select Current All")
      (princ "\n     Opsi Lingkup: Select = Pilih Manual | Current = Layout Aktif | All = Seluruh Gambar")
      (setq scopeMode (getkword "\n 6.) Lingkup Objek [Select/Current/All] <Select>: "))
      (if (not scopeMode) (setq scopeMode "Select"))

      (setq _EZRegex (ez:RegexCreate 
                       pattern
                       (= caseMode "Yes")
                       (= globalMode "All")
                     )
      )
      (if 
        (vl-catch-all-error-p 
          (vl-catch-all-apply 'vlax-put-property (list _EZRegex 'Pattern pattern))
        )
        (progn 
          (ez:Log "Regex Pattern tidak valid!" "E")
          (ez:RegexRelease _EZRegex)
        )
        (progn 
          (cond 
            ((= scopeMode "Select")
             (princ "\n>>> Pilih objek TEXT / MTEXT / LEADER / MLEADER / ATTRIB: ")
             (setq ss (ssget ez:K_TEXT_FILTER))
            )
            ((= scopeMode "Current")
             (setq ss (ssget "_X" (append ez:K_TEXT_FILTER (list (cons 410 (getvar "CTAB"))))))
            )
            ((= scopeMode "All")
             (setq ss (ssget "_X" ez:K_TEXT_FILTER))
            )
          )

          (if ss 
            (progn 
              (setq i              0
                    matchCount     0
                    pendingChanges nil
                    _fmtRgx        (ez:RegexCreate 
                                     "\\\\[^P\\\\{}][^;]*;|\\\\[oOlL~]|[{}]"
                                     T
                                     T
                                   )
              )
              (princ 
                (strcat "\n--- Memindai " (itoa (sslength ss)) " objek teks ---\n")
              )

              (while (< i (sslength ss)) 
                (setq ent (ssname ss i)
                      obj (vlax-ename->vla-object ent)
                )
                (setq objResult (ez:GetTextFromObj obj))
                (if objResult 
                  (progn 
                    (setq obj     (nth 0 objResult)
                          objType (nth 1 objResult)
                          txt     (nth 2 objResult)
                          isMText (or (= objType ez:K_MTEXT) 
                                      (= objType ez:K_MLEADER)
                                  )
                    )
                    (if (and txt (/= txt "")) 
                      (progn 
                        (setq processedRep (ez:ProcessReplacement 
                                             replacement
                                             isMText
                                           )
                        )
                        (setq newTxt (if (= styleMode "Preserve") 
                                       (if 
                                         (vl-catch-all-error-p 
                                           (setq cleanRgx (vl-catch-all-apply 'ez:ReplacePreserveStyle 
                                                                              (list _EZRegex 
                                                                                    _fmtRgx
                                                                                    txt
                                                                                    processedRep
                                                                              )
                                                          )
                                           )
                                         )
                                         txt
                                         cleanRgx
                                       )
                                       (if 
                                         (vl-catch-all-error-p 
                                           (setq cleanRgx (vl-catch-all-apply 'vlax-invoke 
                                                                              (list _EZRegex 
                                                                                    'Replace
                                                                                    txt
                                                                                    processedRep
                                                                              )
                                                          )
                                           )
                                         )
                                         txt
                                         cleanRgx
                                       )
                                     )
                        )
                        (if (/= newTxt txt) 
                          (progn 
                            (setq matchCount (1+ matchCount))
                            (ez:Log 
                              (strcat "  (" 
                                      (itoa (1+ i))
                                      ") "
                                      (ez:TruncateStr (ez:StripMTextFormat txt) 45)
                              )
                              "I"
                            )
                            ;; --- [ LANJUTAN DARI BAGIAN AKHIR ez:RunReplace ] ---
                            (princ 
                              (strcat "\n      -> " 
                                      (ez:TruncateStr 
                                        (ez:StripMTextFormat newTxt)
                                        45
                                      )
                              )
                            )
                            (setq pendingChanges (cons (list obj newTxt) 
                                                       pendingChanges
                                                 )
                            )
                          )
                        )
                      )
                    )
                  )
                )
                (setq i (1+ i))
              )

              (ez:RegexRelease _fmtRgx)
              (ez:RegexRelease _EZRegex)

              (if (> matchCount 0) 
                (progn 
                  (princ 
                    (strcat "\n\n>>> Ditemukan " 
                            (itoa matchCount)
                            " objek yang cocok untuk diubah. <<<\n"
                    )
                  )
                  (initget "Yes No")
                  (setq applyChanges (getkword "Terapkan perubahan sekarang? [Yes/No] <Yes>: "))
                  (if (or (not applyChanges) (= applyChanges "Yes")) 
                    (progn 
                      (foreach change (reverse pendingChanges) 
                        (setq obj    (nth 0 change)
                              newTxt (nth 1 change)
                        )
                        (ez:SetEffectiveText obj newTxt)
                      )
                      (ez:Log 
                        (strcat "Regex Replace Selesai! " 
                                (itoa matchCount)
                                " objek berhasil diperbarui."
                        )
                        "S"
                      )
                    )
                    (ez:Log "Perubahan dibatalkan oleh pengguna." "I")
                  )
                )
                (ez:Log 
                  "Tidak ada teks yang cocok dengan pola Regex tersebut."
                  "I"
                )
              )
            )
            (progn 
              (ez:RegexRelease _EZRegex)
              (ez:Log "Tidak ada objek teks yang dipilih!" "E")
            )
          )
        )
      )
    )
    (ez:Log "Batal: Pattern Regex kosong!" "E")
  )
  (princ)
)

;; ==============================================================================
;; [ SECTION 3: MACRO ENGINE (MC / EZM / PMC) ]
;; ==============================================================================

(defun ez:MacroCommandCallback (calling-reactor command-list / cmdName newStamp) 
  (setq cmdName (car command-list))

  ;; 1. AUTO-RELOAD CHECKER (Cek apakah file .lsp berubah di teks editor)
  (if 
    (and *ez:autoReload* 
         *ez:lspPath*
         cmdName
         (not (vl-position (strcase cmdName) '("RL" "RELOAD" "APPLOAD")))
    )
    (progn 
      (setq newStamp (ez:GetFileStamp *ez:lspPath*))
      (if (and newStamp *ez:lastStamp* (/= newStamp *ez:lastStamp*)) 
        (progn 
          (setq *ez:lastStamp* newStamp)
          (princ 
            (strcat "\n(AUTO-RELOAD) Perubahan terdeteksi pada " 
                    (vl-filename-base *ez:lspPath*)
                    ".lsp! Memuat ulang..."
            )
          )
          (vl-catch-all-apply 'load (list *ez:lspPath*))
        )
      )
    )
  )

  ;; 2. MACRO RECORDER LOGIC
  (if 
    (and *Erz_Macro_Recording* 
         cmdName
         (not 
           (vl-position (strcase cmdName) 
                        '("ERZYSH" "EZ" "MC" "EZM" "PMC" "RL" "RELOAD" "EZAR" 
                          "REDRAW" "REGEN" "PAN" "ZOOM" "U" "UNDO" "CANCEL" "QUIT" 
                          "EXIT"
                         )
           )
         )
    )
    (setq *Erz_Macro_CommandList* (append *Erz_Macro_CommandList* (list cmdName)))
  )
)

(defun ez:PlayMacro (/ ss cmdName) 
  (if (not *Erz_Macro_CommandList*) 
    (ez:Log 
      "Belum ada rekaman Macro! Ketik 'MC' -> pilih 'Record' terlebih dahulu."
      "E"
    )
    (progn 
      (setq ss (ssget "_I"))
      (if (not ss) 
        (progn (princ "\n>>> Pilih objek yang akan dikenai rangkaian Macro: ") 
               (setq ss (ssget))
        )
      )
      (if ss 
        (progn 
          (ez:Log "MEMULAI EKSEKUSI MACRO..." "H")
          (foreach cmdName *Erz_Macro_CommandList* 
            (ez:Log (strcat "Menjalankan Command: " cmdName) "I")
            (command (strcat "_." cmdName) ss "")
            (while (> (getvar "CMDACTIVE") 0) (command pause))
          )
          (ez:Log "Eksekusi Macro selesai!" "S")
        )
        (ez:Log "Batal: Tidak ada objek yang dipilih." "E")
      )
    )
  )
)

(defun ez:RunMacroRecorder (ezDoc / choice) 
  (if *Erz_Macro_Recording* 
    (progn 
      (initget "Stop Play Status Reset")
      (princ "\n  (MACRO RECORDER SEDANG MEREKAM) Opsi: Stop = Berhenti Rekam | Play = Jalankan | Status = Cek | Reset = Hapus")
      (setq choice (getkword "\nPilih Aksi Macro [Stop/Play/Status/Reset] <Stop>: "))
      (if (not choice) (setq choice "Stop"))
    )
    (progn 
      (initget "Record Play Status Reset")
      (princ "\n  (MACRO RECORDER) Opsi: Record = Mulai Rekam | Play = Jalankan Macro | Status = Cek Isi | Reset = Hapus")
      (setq choice (getkword "\nPilih Aksi Macro [Record/Play/Status/Reset] <Play>: "))
      (if (not choice) (setq choice "Play"))
    )
  )

  (cond 
    ((= choice "Record")
     (if *Erz_Macro_Recording* 
       (ez:Log "Sudah dalam mode perekaman! Ketik MC -> Stop untuk berhenti." "I")
       (progn 
         (setq *Erz_Macro_CommandList* nil
               *Erz_Macro_Recording*   T
         )
         (if (not *Erz_Macro_Reactor*) 
           (setq *Erz_Macro_Reactor* (vlr-command-reactor nil 
                                                          '((:vlr-commandWillStart . ez:MacroCommandCallback))
                                     )
           )
         )
         (ez:Log 
           "PEREKAMAN MACRO DIMULAI! Silakan jalankan command AutoCAD seperti biasa."
           "I"
         )
         (ez:Log "Ketik 'MC' lalu pilih 'Stop' jika sudah selesai merekam." "H")
       )
     )
    )
    ((= choice "Stop")
     (if *Erz_Macro_Recording* 
       (progn 
         (setq *Erz_Macro_Recording* nil)
         (ez:Log "Perekaman Macro DIHENTIKAN." "S")
         (if *Erz_Macro_CommandList* 
           (ez:Log 
             (strcat "Urutan Command Terekam: " 
                     (apply 'strcat 
                            (mapcar '(lambda (x) (strcat x " -> ")) 
                                    *Erz_Macro_CommandList*
                            )
                     )
                     "END (Ketik PMC untuk menjalankan)"
             )
             "I"
           )
           (ez:Log "Tidak ada command yang terekam." "E")
         )
       )
       (ez:Log "Macro sedang tidak merekam." "E")
     )
    )
    ((= choice "Play")
     (ez:PlayMacro)
    )
    ((= choice "Status")
     (if *Erz_Macro_CommandList* 
       (ez:Log 
         (strcat "Macro Tersimpan: " 
                 (apply 'strcat 
                        (mapcar '(lambda (x) (strcat x " -> ")) 
                                *Erz_Macro_CommandList*
                        )
                 )
                 "END"
         )
         "I"
       )
       (ez:Log "Belum ada rekaman Macro yang tersimpan." "I")
     )
    )
    ((= choice "Reset")
     (setq *Erz_Macro_CommandList* nil)
     (ez:Log "Memori rekaman Macro berhasil dikosongkan!" "S")
    )
  )
)

;; ==============================================================================
;; [ SECTION 4: SMART INCREMENT ENGINE (EZN) ]
;; ==============================================================================

(defun ez:ParseNumFmt (s / i c nums seps curSep curNum mode) 
  (setq i      1
        nums   nil
        seps   nil
        curSep ""
        curNum nil
        mode   0
  )
  (while (<= i (strlen s)) 
    (setq c (substr s i 1))
    (if (and (>= c "0") (<= c "9")) 
      (progn 
        (if (= mode 0) 
          (setq seps   (cons curSep seps)
                curSep ""
          )
        )
        (if (not curNum) (setq curNum c) (setq curNum (strcat curNum c)))
        (setq mode 1)
      )
      (progn 
        (if (= mode 1) 
          (setq nums   (cons curNum nums)
                curNum nil
          )
        )
        (setq curSep (strcat curSep c)
              mode   0
        )
      )
    )
    (setq i (1+ i))
  )
  (if curNum (setq nums (cons curNum nums)))
  (if (> (strlen curSep) 0) (setq seps (cons curSep seps)))
  (list (reverse nums) (reverse seps))
)

(defun ez:UpdateObjVal (ename newStr / ent entData entType targetFound firstAtt ent2) 
  (setq ent (entget ename))
  (if (not ent) 
    (progn (princ "\n(!) Objek tidak valid.") nil)
    (progn 
      (setq entType (cdr (assoc 0 ent)))
      (cond 
        ((wcmatch entType "TEXT,MTEXT,ATTRIB,ATTDEF")
         (setq ent (subst (cons 1 newStr) (assoc 1 ent) ent))
         (entmod ent)
         (entupd ename)
         T
        )
        ((= entType "INSERT")
         (setq targetFound nil
               firstAtt    nil
         )
         (if (not *ez-mem:targetTag*) 
           (progn 
             (setq ent2 (entnext ename))
             (while (and ent2 (= (cdr (assoc 0 (entget ent2))) "ATTRIB")) 
               (if (not firstAtt) 
                 (setq firstAtt (cdr (assoc 2 (entget ent2))))
               )
               (setq ent2 (entnext ent2))
             )
             (if firstAtt 
               (setq *ez-mem:targetTag* firstAtt)
               (progn (princ "\n(!) Block ini tidak memiliki Attribute.") 
                      (setq targetFound nil)
               )
             )
           )
         )
         (setq ent2 (entnext ename))
         (while (and ent2 (= (cdr (assoc 0 (entget ent2))) "ATTRIB")) 
           (if 
             (and *ez-mem:targetTag* 
                  (= (strcase (cdr (assoc 2 (entget ent2)))) 
                     (strcase *ez-mem:targetTag*)
                  )
             )
             (progn 
               (setq entData (entget ent2))
               (setq entData (subst (cons 1 newStr) (assoc 1 entData) entData))
               (entmod entData)
               (entupd ename)
               (setq targetFound T)
             )
           )
           (setq ent2 (entnext ent2))
         )
         (if targetFound 
           T
           (progn 
             (if *ez-mem:targetTag* 
               (princ 
                 (strcat "\n(!) Tag Attribute '" 
                         *ez-mem:targetTag*
                         "' tidak ditemukan pada Block ini!"
                 )
               )
             )
             nil
           )
         )
        )
        (T
         (princ (strcat "\n(!) Tipe objek " entType " tidak didukung. Dilewati."))
         nil
        )
      )
    )
  )
)

(defun ez:RunIncrement (ezDoc / baseStr parts seps nums prefix1 panelNum midStr 
                        grpNum sel loopAct userOpt currStr ss i
                       ) 
  (ez:Log "SMART AUTO-INCREMENT NUMBERING ENGINE (EZN)" "H")
  (princ "\n  (INFO) Mendukung penomoran tunggal (misal: B-1) maupun ganda (misal: LP1 - 1).")
  (setq baseStr (getstring T 
                           (strcat "\n 1.) Ketik Format Penomoran Awal (contoh: LP1 - 1 atau B1) <" 
                                   *ez-mem:numfmt*
                                   ">: "
                           )
                )
  )
  (if (= baseStr "") (setq baseStr *ez-mem:numfmt*))
  (setq *ez-mem:numfmt* baseStr)

  (setq parts (ez:ParseNumFmt baseStr)
        seps  (cadr parts)
        nums  (car parts)
  )

  (if (>= (length nums) 2) 
    (setq prefix1  (if (nth 0 seps) (nth 0 seps) "")
          panelNum (atoi (nth 0 nums))
          midStr   (if (nth 1 seps) (nth 1 seps) "")
          grpNum   (atoi (nth 1 nums))
    )
    (setq prefix1  (if seps (nth 0 seps) "")
          panelNum 0
          midStr   ""
          grpNum   (if nums (atoi (nth 0 nums)) 1)
    )
  )

  (setq *ez-mem:targetTag* nil)
  (setq loopAct T)

  (while loopAct 
    (setq currStr (if (> panelNum 0) 
                    (strcat prefix1 (itoa panelNum) midStr (itoa grpNum))
                    (strcat prefix1 (itoa grpNum))
                  )
    )
    (princ (strcat "\n>>> Nilai Aktif Berikutnya: ( " currStr " )"))
    (princ "\n    Ketik Pilihan -> (ENTER = Klik 1 Objek | S = Blok Banyak | P = Panel+1 | G = Ubah Nomor | Q = Keluar): ")
    (setq userOpt (strcase (getstring)))

    (cond 
      ((= userOpt "")
       (setq sel (car 
                   (nentsel 
                     (strcat "\n    Klik Teks / Attribute untuk diisi '" 
                             currStr
                             "': "
                     )
                   )
                 )
       )
       (if sel 
         (if (ez:UpdateObjVal sel currStr) 
           (setq grpNum (1+ grpNum))
         )
       )
      )
      ((= userOpt "P")
       (setq panelNum (1+ panelNum)
             grpNum   1
       )
      )
      ((= userOpt "G")
       (setq sel (getint "\n    Masukkan Nomor Urut (Group Number) baru: "))
       (if sel (setq grpNum sel))
      )
      ((= userOpt "S")
       (princ "\n    Blok sekumpulan objek TEXT / MTEXT / INSERT secara berurutan: ")
       (setq ss (ssget 
                  '((-4 . "<OR")
                    (0 . "TEXT")
                    (0 . "MTEXT")
                    (0 . "INSERT")
                    (-4 . "OR>")
                   )
                )
       )
       (if ss 
         (progn 
           (setq i 0)
           (while (< i (sslength ss)) 
             (if (ez:UpdateObjVal (ssname ss i) currStr) 
               (progn 
                 (setq grpNum (1+ grpNum))
                 (setq currStr (if (> panelNum 0) 
                                 (strcat prefix1 
                                         (itoa panelNum)
                                         midStr
                                         (itoa grpNum)
                                 )
                                 (strcat prefix1 (itoa grpNum))
                               )
                 )
               )
             )
             (setq i (1+ i))
           )
         )
       )
      )
      ((= userOpt "Q")
       (setq loopAct nil)
      )
    )
  )
  (setq *ez-mem:numfmt* currStr)
)

;; ==============================================================================
;; [ SECTION 5: CROSS-LAYOUT FIND ENGINE (EZF) ]
;; ==============================================================================

(defun ez:RunCrossFind (ezDoc / pattern useRegex caseMode results layoutName lay obj 
                        objType txt _rgx exeRgx matchFound i sel r zoomEnt patUpper
                       ) 
  (ez:Log "CROSS-LAYOUT TEXT FINDER & AUTO-ZOOM (EZF)" "H")
  (setq pattern (getstring T 
                           "\n 1.) Ketik teks yang dicari di seluruh Layout (mendukung wildcard * dan ?): "
                )
  )
  (if (and pattern (/= pattern "")) 
    (progn 
      (initget "Wildcard Regex")
      (princ "\n     Opsi Mode: Wildcard = Standar tanda * | Regex = Pola Regular Expression")
      (setq useRegex (getkword "\n 2.) Mode Pencarian [Wildcard/Regex] <Wildcard>: "))
      (if (not useRegex) (setq useRegex "Wildcard"))

      (initget "Yes No")
      (setq caseMode (getkword "\n 3.) Abaikan Huruf Besar/Kecil (Case Insensitive)? [Yes/No] <Yes>: "))
      (if (not caseMode) (setq caseMode "Yes"))

      (setq _rgx     (if (= useRegex "Regex") 
                       (ez:RegexCreate pattern (= caseMode "Yes") nil)
                       nil
                     )
            patUpper (if (= useRegex "Wildcard") 
                       (if (= caseMode "Yes") 
                         (strcat "*" (strcase pattern) "*")
                         (strcat "*" pattern "*")
                       )
                       pattern
                     )
            results  nil
      )

      (vlax-for lay (vla-get-Layouts ezDoc) 
        (if (/= (vla-get-name lay) "Model") 
          (progn 
            (setq layoutName (vla-get-name lay))
            (vlax-for obj (vla-get-Block lay) 
              (setq objType (vla-get-ObjectName obj))
              (if (wcmatch objType "*Text*,*Leader*") 
                (progn 
                  (setq txt "")
                  (if (vlax-property-available-p obj 'TextOverride) 
                    (setq txt (vla-get-TextOverride obj))
                  )
                  (if (or (not txt) (= txt "")) 
                    (if (vlax-property-available-p obj 'TextString) 
                      (setq txt (vla-get-TextString obj))
                    )
                  )
                  (if (and txt (/= txt "")) 
                    (progn 
                      (setq matchFound nil)
                      (if (= useRegex "Regex") 
                        (progn 
                          (setq exeRgx (vl-catch-all-apply 'vlax-invoke 
                                                           (list _rgx 'Execute txt)
                                       )
                          )
                          (if 
                            (and (not (vl-catch-all-error-p exeRgx)) 
                                 (> (vlax-get-property exeRgx 'Count) 0)
                            )
                            (setq matchFound T)
                          )
                        )
                        (if (= caseMode "Yes") 
                          (setq matchFound (wcmatch (strcase txt) patUpper))
                          (setq matchFound (wcmatch txt patUpper))
                        )
                      )
                      (if matchFound 
                        (setq results (cons 
                                        (list layoutName 
                                              objType
                                              (ez:TruncateStr 
                                                (ez:StripMTextFormat txt)
                                                55
                                              )
                                              obj
                                        )
                                        results
                                      )
                        )
                      )
                    )
                  )
                )
              )
            )
          )
        )
      )

      (if _rgx (ez:RegexRelease _rgx))

      (if results 
        (progn 
          (setq results (reverse results))
          (textscr)
          (princ "\n=================================================================")
          (princ 
            (strcat "\n  HASIL PENCARIAN EZF: " 
                    (itoa (length results))
                    " teks ditemukan"
            )
          )
          (princ "\n=================================================================")
          (princ "\n  No  | Layout           | Tipe Objek   | Isi Teks")
          (princ "\n------|------------------|--------------|--------------------")
          (setq i 0)
          (foreach r results 
            (princ 
              (strcat "\n  " 
                      (itoa (1+ i))
                      "   | "
                      (substr (strcat (nth 0 r) "                 ") 1 16)
                      " | "
                      (substr (strcat (nth 1 r) "              ") 1 12)
                      " | "
                      (nth 2 r)
              )
            )
            (setq i (1+ i))
          )
          (princ "\n=================================================================")
          (graphscr)

          (initget "Zoom Exit")
          (princ "\n  Opsi: Zoom = Buka Layout & Zoom ke Teks | Exit = Keluar")
          (setq sel (getkword "\nPilih Aksi [Zoom/Exit] <Exit>: "))
          (if (= sel "Zoom") 
            (progn 
              (setq sel (getint 
                          (strcat "\nMasukkan Nomor Urut Hasil (1 s/d " 
                                  (itoa (length results))
                                  "): "
                          )
                        )
              )
              (if (and sel (> sel 0) (<= sel (length results))) 
                (progn 
                  (setq r (nth (- sel 1) results))
                  (setvar "CTAB" (nth 0 r))
                  (setq zoomEnt (vlax-vla-object->ename (nth 3 r)))
                  (command "_.zoom" "_object" zoomEnt "")
                )
              )
            )
          )
        )
        (ez:Log "Teks yang dicari tidak ditemukan di Layout mana pun." "I")
      )
    )
    (ez:Log "Batal: Kata kunci pencarian kosong!" "E")
  )
)

;; ==============================================================================
;; [ SECTION 6: TEXT CASE CONVERTER ENGINE (EZC) ]
;; ==============================================================================

(defun ez:TitleCase (txt / result i len c capNext) 
  (setq txt     (strcase txt T)
        result  ""
        i       1
        len     (strlen txt)
        capNext T
  )
  (while (<= i len) 
    (setq c (substr txt i 1))
    (if capNext 
      (setq result  (strcat result (strcase c))
            capNext nil
      )
      (setq result (strcat result c))
    )
    (if 
      (or (= c " ") 
          (= c "-")
          (= c ".")
          (= c "(")
          (= c "/")
          (and (< i len) (= (substr txt i 2) "\\p"))
      )
      (setq capNext T)
    )
    (setq i (1+ i))
  )
  result
)

(defun ez:SentenceCase (txt / result i len c capNext) 
  (setq txt     (strcase txt T)
        result  ""
        i       1
        len     (strlen txt)
        capNext T
  )
  (while (<= i len) 
    (setq c (substr txt i 1))
    (if (and capNext (/= c " ")) 
      (setq result  (strcat result (strcase c))
            capNext nil
      )
      (setq result (strcat result c))
    )
    (if (or (= c ".") (= c "!") (= c "?")) 
      (setq capNext T)
    )
    (setq i (1+ i))
  )
  result
)

(defun ez:RunCase (ezDoc / caseMode ss i ent obj objType txt newTxt processed) 
  (ez:Log "TEXT CASE CONVERTER ENGINE (EZC)" "H")
  (initget "Upper Lower Title Sentence")
  (princ "\n  Opsi Format: Upper = HURUF KAPITAL | Lower = huruf kecil | Title = Kapital Tiap Kata | Sentence = Kapital Awal Kalimat")
  (setq caseMode (getkword "\n 1.) Pilih Format Huruf [Upper/Lower/Title/Sentence] <Upper>: "))
  (if (not caseMode) (setq caseMode "Upper"))

  (princ "\n 2.) Pilih objek TEXT / MTEXT / LEADER / MLEADER / ATTRIB: ")
  (setq ss (ssget ez:K_TEXT_FILTER))

  (if ss 
    (progn 
      (setq i         0
            processed 0
      )
      (while (< i (sslength ss)) 
        (setq ent    (ssname ss i)
              obj    (vlax-ename->vla-object ent)
              target (ez:ResolveAnnotation obj)
              txt    (ez:GetEffectiveText target)
        )
        (if (and txt (/= txt "")) 
          (progn 
            (setq newTxt (cond 
                           ((= caseMode "Upper") (strcase txt))
                           ((= caseMode "Lower") (strcase txt T))
                           ((= caseMode "Title") (ez:TitleCase txt))
                           ((= caseMode "Sentence") (ez:SentenceCase txt))
                           (T txt)
                         )
            )
            (if (/= newTxt txt) 
              (progn 
                (ez:SetEffectiveText target newTxt)
                (setq processed (1+ processed))
              )
            )
          )
        )
        (setq i (1+ i))
      )
      (ez:Log 
        (strcat (itoa processed) 
                " objek teks berhasil dikonversi ke format "
                caseMode
                " Case."
        )
        "S"
      )
    )
    (ez:Log "Batal: Tidak ada objek teks yang dipilih." "E")
  )
)

;; ==============================================================================
;; [ SECTION 7: VIEWPORT AUDIT ENGINE (EZVA) ]
;; ==============================================================================

(defun ez:RunVpAudit (ezDoc / layList issues vpCnt vpScale stdScales vpLocked vpW vpH 
                      tLayout trgChild i sel fixed iss
                     ) 
  (ez:Log "VIEWPORT AUDIT & AUTO-LOCK ENGINE (EZVA)" "H")

  (setq stdScales '(0.001 0.002 0.005 0.01 0.02 0.05 0.1 0.2 0.5 1.0 2.0 5.0 10.0 
                    20.0 25.0 40.0 50.0 75.0 100.0 125.0 150.0 200.0 250.0 300.0 400.0 
                    500.0 1000.0 2000.0 5000.0
                   )
  )

  (setq layList (ez:GetSortedLayouts ezDoc T)
        issues  nil
        vpCnt   0
  )

  (foreach tLayout layList 
    (vlax-for trgChild (vla-get-Block tLayout) 
      (if (ez:IsRealViewport trgChild) 
        (progn 
          (setq vpCnt (1+ vpCnt))
          (setq vpLocked :vlax-false)
          (if (vlax-property-available-p trgChild 'DisplayLocked) 
            (setq vpLocked (vla-get-DisplayLocked trgChild))
          )
          (if (= vpLocked :vlax-false) 
            (setq issues (cons 
                           (list "UNLOCKED" 
                                 (vla-get-name tLayout)
                                 "Viewport belum dikunci (DisplayLocked = False)"
                                 trgChild
                           )
                           issues
                         )
            )
          )

          (if 
            (and 
              (not 
                (vl-catch-all-error-p 
                  (vl-catch-all-apply 'vla-get-CustomScale (list trgChild))
                )
              )
              (> (vla-get-CustomScale trgChild) 0.0)
            )
            (progn 
              (setq vpScale (/ 1.0 (vla-get-CustomScale trgChild)))
              (if 
                (not 
                  (vl-some '(lambda (s) (<= (abs (- vpScale s)) 0.01)) stdScales)
                )
                (setq issues (cons 
                               (list "NONSTD_SCALE" 
                                     (vla-get-name tLayout)
                                     (strcat "Skala tidak standar: 1:" 
                                             (rtos vpScale 2 2)
                                     )
                                     trgChild
                               )
                               issues
                             )
                )
              )
            )
          )

          (setq vpW 0.0
                vpH 0.0
          )
          (if (vlax-property-available-p trgChild 'Width) 
            (setq vpW (vla-get-Width trgChild))
          )
          (if (vlax-property-available-p trgChild 'Height) 
            (setq vpH (vla-get-Height trgChild))
          )
          (if (or (<= vpW 0.01) (<= vpH 0.01)) 
            (setq issues (cons 
                           (list "ZERO_SIZE" 
                                 (vla-get-name tLayout)
                                 (strcat "Viewport ukuran sangat kecil/nol: W=" 
                                         (rtos vpW 2 2)
                                         " H="
                                         (rtos vpH 2 2)
                                 )
                                 trgChild
                           )
                           issues
                         )
            )
          )
        )
      )
    )
  )

  (textscr)
  (princ "\n=================================================================")
  (princ (strcat "\n  HASIL AUDIT VIEWPORT: " (itoa vpCnt) " Viewport diperiksa"))
  (princ (strcat "\n  Total Temuan Masalah: " (itoa (length issues))))
  (princ "\n=================================================================")

  (if issues 
    (progn 
      (setq issues (reverse issues))
      (princ "\n  No  | Kategori         | Layout           | Detail Masalah")
      (princ "\n------|------------------|------------------|--------------------")
      (setq i 0)
      (foreach iss issues 
        (princ 
          (strcat "\n  " 
                  (itoa (1+ i))
                  "   | "
                  (substr (strcat (nth 0 iss) "                 ") 1 16)
                  " | "
                  (substr (strcat (nth 1 iss) "                 ") 1 16)
                  " | "
                  (nth 2 iss)
          )
        )
        (setq i (1+ i))
      )
      (princ "\n=================================================================")

      (initget "Fix Exit")
      (princ "\n  Opsi: Fix = Kunci otomatis semua Viewport yang belum terkunci | Exit = Keluar")
      (setq sel (getkword "\nPilih Aksi [Fix/Exit] <Exit>: "))
      (if (= sel "Fix") 
        (progn 
          (setq fixed 0)
          (foreach iss issues 
            (if (= (nth 0 iss) "UNLOCKED") 
              (progn 
                (vl-catch-all-apply 'vla-put-DisplayLocked 
                                    (list (nth 3 iss) :vlax-true)
                )
                (setq fixed (1+ fixed))
              )
            )
          )
          (ez:Log (strcat (itoa fixed) " Viewport berhasil dikunci otomatis.") "S")
        )
      )
    )
    (princ "\n  Semua Viewport dalam kondisi baik (Terkunci & Skala Standar)!")
  )
  (princ "\n=================================================================")
  (graphscr)
)


;; ==============================================================================
;; [ SECTION 7.1: SMART VIEW MANAGER & UTM-SAFE ZOOM (EZV / EZVO) ]
;; ==============================================================================

(defun ez:SanitizeViewName (rawName / cleaned badChars ch)
  (setq cleaned  (vl-string-trim " \t\r\n" (if rawName rawName ""))
        badChars '("<" ">" "/" "\\" "\"" ":" ";" "?" "*" "|" "=" "`")
  )
  ;; Ubah newline / tab menjadi spasi
  (while (vl-string-search "\n" cleaned)
    (setq cleaned (vl-string-subst " " "\n" cleaned))
  )
  (while (vl-string-search "\r" cleaned)
    (setq cleaned (vl-string-subst " " "\r" cleaned))
  )
  (while (vl-string-search "\t" cleaned)
    (setq cleaned (vl-string-subst " " "\t" cleaned))
  )
  (foreach ch badChars
    (while (vl-string-search ch cleaned)
      (setq cleaned (vl-string-subst "_" ch cleaned))
    )
  )
  ;; Rapikan spasi ganda
  (while (vl-string-search "  " cleaned)
    (setq cleaned (vl-string-subst " " "  " cleaned))
  )
  (vl-string-trim " ." cleaned)
)

(defun ez:PickTextAsName (promptMsg / sel ent vlaObj rawTxt cleanTxt ed)
  ;; Ambil nama langsung dari klik TEXT / MTEXT / LEADER / MLEADER / ATTRIB / ATTDEF / DIM / Nested Text
  (setq cleanTxt nil)
  (setq sel (nentsel promptMsg))
  (if sel
    (progn
      (setq ent    (car sel)
            vlaObj (vlax-ename->vla-object ent)
            rawTxt (ez:GetEffectiveText vlaObj)
      )
      ;; Fallback jika objek adalah Dimension tanpa override (ambil angka Measurement)
      (if (and (= rawTxt "") (vlax-property-available-p vlaObj 'Measurement))
        (setq rawTxt (rtos (vlax-get-property vlaObj 'Measurement) 2 2))
      )
      ;; Fallback DXF group 1 / 304 (untuk entitas teks/tabel tertentu)
      (if (= rawTxt "")
        (progn
          (setq ed (entget ent))
          (cond
            ((cdr (assoc 1 ed)) (setq rawTxt (cdr (assoc 1 ed))))
            ((cdr (assoc 304 ed)) (setq rawTxt (cdr (assoc 304 ed))))
          )
        )
      )
      ;; Jika klik garis leader/mleader yang nested, coba ambil parent entity (cadddr sel)
      (if (and (= rawTxt "") (cadddr sel))
        (progn
          (setq vlaObj (vlax-ename->vla-object (car (cadddr sel)))
                rawTxt (ez:GetEffectiveText vlaObj)
          )
        )
      )
      (if (and rawTxt (/= rawTxt ""))
        (progn
          (setq rawTxt   (ez:StripMTextFormat rawTxt)
                cleanTxt (ez:SanitizeViewName rawTxt)
          )
          (if (> (strlen cleanTxt) 80)
            (setq cleanTxt (vl-string-trim " ." (substr cleanTxt 1 80)))
          )
          (if (/= cleanTxt "")
            (ez:Log (strcat "Nama diambil dari teks -> '" cleanTxt "'") "S")
            (progn
              (ez:Log "Teks terpilih kosong setelah dibersihkan." "E")
              (setq cleanTxt nil)
            )
          )
        )
        (ez:Log "Objek yang diklik tidak memiliki teks (klik TEXT/MTEXT/LEADER/MLEADER/ATTRIB)." "E")
      )
    )
    (ez:Log "Batal memilih teks." "I")
  )
  cleanTxt
)

(defun ez:GetSortedViewNames (ezDoc / result)
  (setq result nil)
  (vlax-for vObj (vla-get-Views ezDoc)
    (setq result (cons (vla-get-Name vObj) result))
  )
  (vl-sort result '(lambda (a b) (< (strcase a) (strcase b))))
)

(defun ez:GetEntityBBox (ent / vlaObj minPt maxPt p1 p2)
  (setq vlaObj (if ent (vlax-ename->vla-object ent) nil))
  (if (and vlaObj
           (not (vl-catch-all-error-p
                  (vl-catch-all-apply 'vla-GetBoundingBox (list vlaObj 'minPt 'maxPt))
                )
           )
      )
    (progn
      (setq p1 (vlax-safearray->list
                 (if (= (type minPt) 'variant) (vlax-variant-value minPt) minPt)
               )
            p2 (vlax-safearray->list
                 (if (= (type maxPt) 'variant) (vlax-variant-value maxPt) maxPt)
               )
      )
      (list (list (float (car p1)) (float (cadr p1)) 0.0)
            (list (float (car p2)) (float (cadr p2)) 0.0)
      )
    )
    nil
  )
)

(defun ez:GetSelectionBBox (ss / i ent bBox p1 p2 minX minY maxX maxY)
  (if (and ss (> (sslength ss) 0))
    (progn
      (setq i 0)
      (repeat (sslength ss)
        (setq ent  (ssname ss i)
              bBox (ez:GetEntityBBox ent)
              i    (1+ i)
        )
        (if bBox
          (progn
            (setq p1 (car bBox)
                  p2 (cadr bBox)
            )
            (if (not minX)
              (setq minX (car p1)
                    minY (cadr p1)
                    maxX (car p2)
                    maxY (cadr p2)
              )
              (setq minX (min minX (car p1))
                    minY (min minY (cadr p1))
                    maxX (max maxX (car p2))
                    maxY (max maxY (cadr p2))
              )
            )
          )
        )
      )
    )
  )
  (if minX
    (list (list (float minX) (float minY) 0.0)
          (list (float maxX) (float maxY) 0.0)
    )
    nil
  )
)

(defun ez:SafeZoomBBox (bBox padRatio / p1 p2 dx dy padX padY u1 u2)
  ;; Zoom Window berbasis Bounding Box WCS -> aman dari bug Zoom Object di koordinat besar (UTM/Geolocation)
  (if bBox
    (progn
      (setq p1   (car bBox)
            p2   (cadr bBox)
            dx   (max 1e-3 (abs (- (car p2) (car p1))))
            dy   (max 1e-3 (abs (- (cadr p2) (cadr p1))))
            padX (* dx (if padRatio padRatio 0.05))
            padY (* dy (if padRatio padRatio 0.05))
            u1   (trans (list (- (car p1) padX) (- (cadr p1) padY) 0.0) 0 1)
            u2   (trans (list (+ (car p2) padX) (+ (cadr p2) padY) 0.0) 0 1)
      )
      (command "_.zoom" "_window" "_non" u1 "_non" u2)
      T
    )
    nil
  )
)

(defun ez:SaveNamedView (ezDoc vName / cleanName viewsCol existing)
  (setq cleanName (ez:SanitizeViewName vName))
  (if (= cleanName "")
    (progn
      (ez:Log "Nama View tidak boleh kosong." "E")
      nil
    )
    (progn
      (setq viewsCol (vla-get-Views ezDoc))
      ;; Jika nama view sudah ada, hapus dulu agar tidak muncul prompt konfirmasi overwrite
      (if (not (vl-catch-all-error-p
                 (setq existing (vl-catch-all-apply 'vla-Item (list viewsCol cleanName)))
               )
          )
        (vl-catch-all-apply 'vla-Delete (list existing))
      )
      (command "_.view" "_save" cleanName)
      (ez:Log (strcat "View '" cleanName "' berhasil disimpan.") "S")
      cleanName
    )
  )
)

(defun ez:RestoreNamedView (ezDoc vName / viewsCol)
  (setq viewsCol (vla-get-Views ezDoc))
  (if (and vName
           (/= vName "")
           (not (vl-catch-all-error-p
                  (vl-catch-all-apply 'vla-Item (list viewsCol vName))
                )
           )
      )
    (progn
      (command "_.view" "_restore" vName)
      (ez:Log (strcat "Berpindah ke View '" vName "'.") "S")
      T
    )
    (progn
      (ez:Log (strcat "View '" (if vName vName "") "' tidak ditemukan.") "E")
      nil
    )
  )
)

(defun ez:DeleteNamedView (ezDoc vName / viewsCol vObj)
  (setq viewsCol (vla-get-Views ezDoc))
  (if (and vName
           (/= vName "")
           (not (vl-catch-all-error-p
                  (setq vObj (vl-catch-all-apply 'vla-Item (list viewsCol vName)))
                )
           )
      )
    (if (not (vl-catch-all-error-p (vl-catch-all-apply 'vla-Delete (list vObj))))
      (progn
        (ez:Log (strcat "View '" vName "' berhasil dihapus.") "S")
        T
      )
      (progn
        (ez:Log (strcat "Gagal menghapus View '" vName "'.") "E")
        nil
      )
    )
    (progn
      (ez:Log "View tidak ditemukan." "E")
      nil
    )
  )
)

(defun ez:RunSafeZoomObj (ezDoc / ss bBox)
  ;; Pengganti Zoom -> Object (Z -> O) yang anti-mental pada koordinat besar / Geolocation / UTM
  (ez:Log "UTM-SAFE ZOOM TO OBJECT (EZVO)" "H")
  (setq ss (ssget "_I"))
  (if (not ss)
    (progn
      (princ "\n  Pilih objek/kotak target yang ingin di-zoom (aman untuk koordinat UTM/Civil 3D): ")
      (setq ss (ssget))
    )
  )
  (if (and ss (> (sslength ss) 0))
    (progn
      (setq bBox (ez:GetSelectionBBox ss))
      (if (ez:SafeZoomBBox bBox *ez-mem:viewPad*)
        (ez:Log (strcat "Zoom sukses ke " (itoa (sslength ss)) " objek terpilih (UTM-Safe Window).") "S")
        (ez:Log "Gagal membaca Bounding Box objek terpilih." "E")
      )
    )
    (ez:Log "Batal: Tidak ada objek yang dipilih." "E")
  )
)

(defun ez:RunViewManager (ezDoc / dcl_file f dcl_id loopActive viewNames selIdx
                          inputName dclRes targetName ss bBox savedName pickedTxt
                         )
  (ez:Log "SMART VIEW MANAGER & UTM-SAFE ZOOM (EZV)" "H")
  (princ "\n  (INFO) Simpan, panggil, & kelola Named Views + Zoom Object aman untuk Civil 3D / UTM.")

  (setq dcl_file (vl-filename-mktemp "erz_view.dcl"))
  (setq f (open dcl_file "w"))
  (write-line "erz_view : dialog { label = \"Erzysh Smart View Manager (EZV)\";" f)
  (write-line "  : boxed_column { label = \"Daftar Named Views Tersimpan (Double-Click = Jump)\";" f)
  (write-line "    : list_box { key = \"v_list\"; width = 48; height = 10; }" f)
  (write-line "  }" f)
  (write-line "  : boxed_column { label = \"Simpan View Baru\";" f)
  (write-line "    : row {" f)
  (write-line "      : edit_box { key = \"v_name\"; label = \"Nama View:\"; edit_width = 26; }" f)
  (write-line "      : button { key = \"btn_pick_vname\"; label = \"Pick Teks\"; fixed_width = true; width = 12; }" f)
  (write-line "    }" f)
  (write-line "  }" f)
  (write-line "  : row {" f)
  (write-line "    : button { key = \"btn_restore\"; label = \"Jump / Restore\"; is_default = true; fixed_width = true; width = 18; }" f)
  (write-line "    : button { key = \"btn_save_cur\"; label = \"Save Layar Ini\"; fixed_width = true; width = 18; }" f)
  (write-line "    : button { key = \"btn_save_obj\"; label = \"Save dari Objek\"; fixed_width = true; width = 18; }" f)
  (write-line "  }" f)
  (write-line "  : row {" f)
  (write-line "    : button { key = \"btn_zoom_obj\"; label = \"Zoom Objek (UTM)\"; fixed_width = true; width = 18; }" f)
  (write-line "    : button { key = \"btn_quick_plot\"; label = \"Auto-Plot (EZPLOT)\"; fixed_width = true; width = 18; }" f)
  (write-line "    : button { key = \"btn_delete\"; label = \"Hapus View\"; fixed_width = true; width = 18; }" f)
  (write-line "  }" f)
  (write-line "  : row { alignment = centered;" f)
  (write-line "    : button { key = \"cancel\"; label = \"Tutup\"; is_cancel = true; fixed_width = true; width = 18; }" f)
  (write-line "  }" f)
  (write-line "}" f)
  (close f)

  (setq dcl_id (load_dialog dcl_file))
  (if (< dcl_id 0)
    (progn (ez:Log "Dialog DCL EZV gagal dimuat." "E") (vl-file-delete dcl_file) (exit))
  )

  (setq loopActive T
        selIdx     0
  )

  (while loopActive
    (setq viewNames (ez:GetSortedViewNames ezDoc))
    (if (and viewNames (>= selIdx (length viewNames)))
      (setq selIdx (max 0 (1- (length viewNames))))
    )

    (if (new_dialog "erz_view" dcl_id)
      (progn
        (start_list "v_list")
        (if viewNames
          (mapcar 'add_list viewNames)
          (add_list "(Belum ada Named View tersimpan)")
        )
        (end_list)

        (if viewNames
          (progn
            (set_tile "v_list" (itoa selIdx))
            (mode_tile "btn_restore" 0)
            (mode_tile "btn_delete" 0)
          )
          (progn
            (mode_tile "btn_restore" 1)
            (mode_tile "btn_delete" 1)
          )
        )

        (set_tile "v_name" *ez-mem:viewName*)

        (action_tile "v_list"
          "(setq selIdx (atoi $value)) (if (and (= $reason 4) viewNames) (done_dialog 1))"
        )
        (action_tile "btn_restore"
          "(setq selIdx (atoi (get_tile \"v_list\"))) (done_dialog 1)"
        )
        (action_tile "btn_save_cur"
          "(setq inputName (get_tile \"v_name\")) (done_dialog 2)"
        )
        (action_tile "btn_save_obj"
          "(setq inputName (get_tile \"v_name\")) (done_dialog 3)"
        )
        (action_tile "btn_delete"
          "(setq selIdx (atoi (get_tile \"v_list\"))) (done_dialog 4)"
        )
        (action_tile "btn_zoom_obj" "(done_dialog 5)")
        (action_tile "btn_quick_plot" "(done_dialog 6)")
        (action_tile "btn_pick_vname" "(done_dialog 7)")
        (action_tile "cancel" "(done_dialog 0)")

        (setq dclRes (start_dialog))

        (cond
          ((= dclRes 0)
           (setq loopActive nil)
          )
          ((= dclRes 1)
           (if (and viewNames (< selIdx (length viewNames)))
             (progn
               (setq targetName (nth selIdx viewNames))
               (ez:RestoreNamedView ezDoc targetName)
               (setq loopActive nil)
             )
           )
          )
          ((= dclRes 2)
           (setq savedName (ez:SaveNamedView ezDoc inputName))
           (if savedName
             (setq *ez-mem:viewName* (ez:AutoIncStr savedName))
           )
          )
          ((= dclRes 3)
           (princ (strcat "\n  Klik objek/kotak untuk View '" inputName "': "))
           (setq ss (ssget))
           (if (and ss (> (sslength ss) 0))
             (progn
               (setq bBox (ez:GetSelectionBBox ss))
               (if (ez:SafeZoomBBox bBox *ez-mem:viewPad*)
                 (progn
                   (setq savedName (ez:SaveNamedView ezDoc inputName))
                   (if savedName
                     (setq *ez-mem:viewName* (ez:AutoIncStr savedName))
                   )
                 )
                 (ez:Log "Gagal menghitung Bounding Box objek." "E")
               )
             )
             (ez:Log "Batal memilih objek." "I")
           )
          )
          ((= dclRes 4)
           (if (and viewNames (< selIdx (length viewNames)))
             (ez:DeleteNamedView ezDoc (nth selIdx viewNames))
           )
          )
          ((= dclRes 5)
           (ez:RunSafeZoomObj ezDoc)
           (setq loopActive nil)
          )
          ((= dclRes 6)
           (setq loopActive nil)
           (unload_dialog dcl_id)
           (vl-file-delete dcl_file)
           (setq dcl_id -1)
           (ez:RunSmartPlot ezDoc)
          )
          ((= dclRes 7)
           (setq pickedTxt (ez:PickTextAsName "\n  Klik TEXT/MTEXT/LEADER/MLEADER/ATTRIB untuk Nama View: "))
           (if pickedTxt
             (setq *ez-mem:viewName* pickedTxt)
           )
          )
        )
      )
      (progn
        (ez:Log "Dialog DCL EZV gagal dibuka." "E")
        (setq loopActive nil)
      )
    )
  )

  (if (>= dcl_id 0) (unload_dialog dcl_id))
  (if (findfile dcl_file) (vl-file-delete dcl_file))
)

;; ==============================================================================
;; [ SECTION 7.2: SMART AUTO-PLOT STUDIO (EZPLOT) ]
;; ==============================================================================
;; Fitur:
;; - Mode Single, Batch Per-Objek/Per-Kotak (urut atas->bawah, kiri->kanan), & Batch Loop.
;; - Otomatis bikin Temp Bounding Box di layer Defpoints untuk objek non-kotak / multi-objek
;;   (langsung plot jika sudah kotak).
;; - Output rasio pas sesuai Bounding Box (tanpa border kosong/letterbox).
;; - Format: JPG, PNG (Solid), PNG (Transparan), PDF (Vektor), WEBP.
;; - Resolusi: Rendah (960px), Standar (1600px), Tinggi (2560px), Sangat Tinggi (4096px).
;; - Tombol Pick Teks + Persistent Memory (termasuk Margin Padding %).

(defun ez:IsAxisRectPoly (ent / ed etype flag pts uniqX uniqY p isOk)
  ;; Cek apakah entitas tunggal sudah berupa LWPOLYLINE kotak tertutup 4 sudut ortogonal
  (setq ed    (if ent (entget ent) nil)
        etype (if ed (cdr (assoc 0 ed)) "")
        isOk  nil
  )
  (if (= etype "LWPOLYLINE")
    (progn
      (setq flag (cdr (assoc 70 ed))
            pts  nil
      )
      (foreach item ed
        (if (= (car item) 10)
          (setq pts (cons (cdr item) pts))
        )
      )
      (if (and (= (length pts) 4) (= (logand flag 1) 1))
        (progn
          (setq uniqX nil uniqY nil)
          (foreach p pts
            (if (not (vl-some '(lambda (x) (<= (abs (- x (car p))) 1e-3)) uniqX))
              (setq uniqX (cons (car p) uniqX))
            )
            (if (not (vl-some '(lambda (y) (<= (abs (- y (cadr p))) 1e-3)) uniqY))
              (setq uniqY (cons (cadr p) uniqY))
            )
          )
          (if (and (= (length uniqX) 2) (= (length uniqY) 2))
            (setq isOk T)
          )
        )
      )
    )
  )
  isOk
)

(defun ez:CreateTempDefpointsBox (p1 p2 / x1 y1 x2 y2 ent)
  ;; Membuat LWPOLYLINE kotak sementara pada layer Defpoints (non-plotting)
  (ez:EnsureLayer "Defpoints" 7)
  (setq x1  (float (min (car p1) (car p2)))
        y1  (float (min (cadr p1) (cadr p2)))
        x2  (float (max (car p1) (car p2)))
        y2  (float (max (cadr p1) (cadr p2)))
        ent (entmakex
              (list
                '(0 . "LWPOLYLINE")
                '(100 . "AcDbEntity")
                '(8 . "Defpoints")
                '(100 . "AcDbPolyline")
                '(90 . 4)
                '(70 . 1)
                (list 10 x1 y1)
                (list 10 x2 y1)
                (list 10 x2 y2)
                (list 10 x1 y2)
              )
            )
  )
  (setq *ez:tempPlotBox* ent)
  ent
)

(defun ez:EnsureTrailingSlash (dirPath / d lastCh)
  (setq d (vl-string-trim " \t" (if dirPath dirPath "")))
  (if (= d "")
    (setq d (getvar "DWGPREFIX"))
  )
  (if (and d (> (strlen d) 0))
    (progn
      (setq lastCh (substr d (strlen d) 1))
      (if (and (/= lastCh "\\") (/= lastCh "/"))
        (setq d (strcat d "\\"))
      )
    )
  )
  d
)

(defun ez:PickFolderShell (promptMsg / sh folder selfObj resPath)
  (setq resPath nil)
  (if (not (vl-catch-all-error-p
             (setq sh (vl-catch-all-apply 'vlax-create-object (list "Shell.Application")))
           )
      )
    (progn
      (if (not (vl-catch-all-error-p
                 (setq folder (vl-catch-all-apply 'vlax-invoke (list sh 'BrowseForFolder 0 promptMsg 0)))
               )
          )
        (if folder
          (progn
            (setq selfObj (vlax-get-property folder 'Self))
            (setq resPath (vlax-get-property selfObj 'Path))
            (vl-catch-all-apply 'vlax-release-object (list selfObj))
            (vl-catch-all-apply 'vlax-release-object (list folder))
          )
        )
      )
      (vl-catch-all-apply 'vlax-release-object (list sh))
    )
  )
  resPath
)

(defun ez:RunCommandPlot (device media isRaster orient ctbName u1 u2 outFile /
                          oldBg oldFd isModel
                         )
  ;; Menjalankan -PLOT sinkron secara aman untuk Model Space maupun Paper Space
  (setq oldBg   (getvar "BACKGROUNDPLOT")
        oldFd   (getvar "FILEDIA")
        isModel (= (strcase (getvar "CTAB")) "MODEL")
  )
  (if (findfile outFile) (vl-file-delete outFile))
  (setvar "BACKGROUNDPLOT" 0)
  (setvar "FILEDIA" 0)

  (if isRaster
    ;; PublishToWeb PNG/JPG: TIDAK ada prompt Paper Units (langsung orientasi)
    (if isModel
      (command "_.plot" "_y" "" device media orient "_n" "_w" "_non" u1 "_non" u2
               "_f" "_c" "_y" ctbName "_y" "_a" outFile "_n" "_y")
      (command "_.plot" "_y" "" device media orient "_n" "_w" "_non" u1 "_non" u2
               "_f" "_c" "_y" ctbName "_y" "_n" "_n" "_n" outFile "_n" "_y")
    )
    ;; DWG To PDF.pc3: ADA prompt Paper Units ("_m" = Millimeters)
    (if isModel
      (command "_.plot" "_y" "" device media "_m" orient "_n" "_w" "_non" u1 "_non" u2
               "_f" "_c" "_y" ctbName "_y" "_a" outFile "_n" "_y")
      (command "_.plot" "_y" "" device media "_m" orient "_n" "_w" "_non" u1 "_non" u2
               "_f" "_c" "_y" ctbName "_y" "_n" "_n" "_n" outFile "_n" "_y")
    )
  )

  (setvar "BACKGROUNDPLOT" oldBg)
  (setvar "FILEDIA" oldFd)
  (not (null (findfile outFile)))
)

(defun ez:PsEscapeSingle (s / out pos)
  ;; Escape single quote untuk string PowerShell (' -> '')
  (setq out "" pos 1)
  (while (<= pos (strlen s))
    (if (= (substr s pos 1) "'")
      (setq out (strcat out "''"))
      (setq out (strcat out (substr s pos 1)))
    )
    (setq pos (1+ pos))
  )
  out
)

(defun ez:ProcessRasterPS (rawPng finalPath fmtKey targetMax ratio /
                           psFile statusFile f wsh cmd statusLine
                          )
  ;; Crop tepat sesuai rasio bounding box + resize resolusi + PNG transparan / JPG / WEBP
  (setq psFile     (vl-filename-mktemp "ezplot.ps1")
        statusFile (vl-filename-mktemp "ezplot_st.txt")
        f          (open psFile "w")
  )
  (write-line "$ErrorActionPreference = 'Stop'" f)
  (write-line "Add-Type -AssemblyName System.Drawing" f)
  (write-line (strcat "$rawPath = '" (ez:PsEscapeSingle rawPng) "'") f)
  (write-line (strcat "$outPath = '" (ez:PsEscapeSingle finalPath) "'") f)
  (write-line (strcat "$statusPath = '" (ez:PsEscapeSingle statusFile) "'") f)
  (write-line (strcat "$fmt = '" fmtKey "'") f)
  (write-line (strcat "$targetMax = " (itoa targetMax)) f)
  (write-line (strcat "$ratio = [double]" (rtos ratio 2 8)) f)

  (write-line "try {" f)
  (write-line "  $src = [System.Drawing.Bitmap]::new($rawPath)" f)
  (write-line "  $imgW = [double]$src.Width; $imgH = [double]$src.Height" f)
  (write-line "  if (($imgW / $imgH) -gt $ratio) {" f)
  (write-line "    $cropH = [int]$imgH" f)
  (write-line "    $cropW = [int][Math]::Max(1, [Math]::Min($imgW, [Math]::Round($imgH * $ratio)))" f)
  (write-line "  } else {" f)
  (write-line "    $cropW = [int]$imgW" f)
  (write-line "    $cropH = [int][Math]::Max(1, [Math]::Min($imgH, [Math]::Round($imgW / $ratio)))" f)
  (write-line "  }" f)
  (write-line "  $cropX = [int][Math]::Max(0, [Math]::Floor(($imgW - $cropW) / 2.0))" f)
  (write-line "  $cropY = [int][Math]::Max(0, [Math]::Floor(($imgH - $cropH) / 2.0))" f)
  (write-line "  if ($ratio -ge 1.0) {" f)
  (write-line "    $outW = [int]$targetMax" f)
  (write-line "    $outH = [int][Math]::Max(1, [Math]::Round($targetMax / $ratio))" f)
  (write-line "  } else {" f)
  (write-line "    $outH = [int]$targetMax" f)
  (write-line "    $outW = [int][Math]::Max(1, [Math]::Round($targetMax * $ratio))" f)
  (write-line "  }" f)
  (write-line "  $dst = [System.Drawing.Bitmap]::new($outW, $outH, [System.Drawing.Imaging.PixelFormat]::Format32bppArgb)" f)
  (write-line "  $g = [System.Drawing.Graphics]::FromImage($dst)" f)
  (write-line "  $g.InterpolationMode = [System.Drawing.Drawing2D.InterpolationMode]::HighQualityBicubic" f)
  (write-line "  $g.SmoothingMode = [System.Drawing.Drawing2D.SmoothingMode]::HighQuality" f)
  (write-line "  $g.PixelOffsetMode = [System.Drawing.Drawing2D.PixelOffsetMode]::HighQuality" f)
  (write-line "  $g.CompositingQuality = [System.Drawing.Drawing2D.CompositingQuality]::HighQuality" f)
  (write-line "  $g.Clear([System.Drawing.Color]::White)" f)
  (write-line "  $srcRect = [System.Drawing.Rectangle]::new($cropX, $cropY, $cropW, $cropH)" f)
  (write-line "  $dstRect = [System.Drawing.Rectangle]::new(0, 0, $outW, $outH)" f)
  (write-line "  $g.DrawImage($src, $dstRect, $srcRect, [System.Drawing.GraphicsUnit]::Pixel)" f)
  (write-line "  $g.Dispose(); $src.Dispose()" f)

  ;; Fast LockBits transparency for PNG_TRANS
  (write-line "  if ($fmt -eq 'PNG_TRANS') {" f)
  (write-line "    $cs = @'" f)
  (write-line "using System;" f)
  (write-line "using System.Drawing;" f)
  (write-line "using System.Drawing.Imaging;" f)
  (write-line "using System.Runtime.InteropServices;" f)
  (write-line "public class EzTransHelper {" f)
  (write-line "  public static void RemoveWhite(Bitmap bmp, byte thresh) {" f)
  (write-line "    Rectangle r = new Rectangle(0, 0, bmp.Width, bmp.Height);" f)
  (write-line "    BitmapData d = bmp.LockBits(r, ImageLockMode.ReadWrite, PixelFormat.Format32bppArgb);" f)
  (write-line "    int n = Math.Abs(d.Stride) * bmp.Height;" f)
  (write-line "    byte[] buf = new byte[n];" f)
  (write-line "    Marshal.Copy(d.Scan0, buf, 0, n);" f)
  (write-line "    for (int i = 0; i < n; i += 4) {" f)
  (write-line "      if (buf[i] >= thresh && buf[i+1] >= thresh && buf[i+2] >= thresh) { buf[i+3] = 0; }" f)
  (write-line "    }" f)
  (write-line "    Marshal.Copy(buf, 0, d.Scan0, n);" f)
  (write-line "    bmp.UnlockBits(d);" f)
  (write-line "  }" f)
  (write-line "}" f)
  (write-line "'@" f)
  (write-line "    if (-not ([System.Management.Automation.PSTypeName]'EzTransHelper').Type) {" f)
  (write-line "      Add-Type -TypeDefinition $cs -ReferencedAssemblies System.Drawing" f)
  (write-line "    }" f)
  (write-line "    [EzTransHelper]::RemoveWhite($dst, 248)" f)
  (write-line "    $dst.Save($outPath, [System.Drawing.Imaging.ImageFormat]::Png)" f)
  (write-line "    $dst.Dispose()" f)
  (write-line "    Set-Content -Path $statusPath -Value ('OK|' + $outW + 'x' + $outH + '|' + $outPath)" f)
  (write-line "  } elseif ($fmt -eq 'PNG') {" f)
  (write-line "    $dst.Save($outPath, [System.Drawing.Imaging.ImageFormat]::Png)" f)
  (write-line "    $dst.Dispose()" f)
  (write-line "    Set-Content -Path $statusPath -Value ('OK|' + $outW + 'x' + $outH + '|' + $outPath)" f)
  (write-line "  } elseif ($fmt -eq 'JPG') {" f)
  (write-line "    $codec = [System.Drawing.Imaging.ImageCodecInfo]::GetImageEncoders() | Where-Object { $_.MimeType -eq 'image/jpeg' } | Select-Object -First 1" f)
  (write-line "    $ep = [System.Drawing.Imaging.EncoderParameters]::new(1)" f)
  (write-line "    $ep.Param[0] = [System.Drawing.Imaging.EncoderParameter]::new([System.Drawing.Imaging.Encoder]::Quality, [long]95)" f)
  (write-line "    $dst.Save($outPath, $codec, $ep)" f)
  (write-line "    $dst.Dispose()" f)
  (write-line "    Set-Content -Path $statusPath -Value ('OK|' + $outW + 'x' + $outH + '|' + $outPath)" f)
  (write-line "  } elseif ($fmt -eq 'WEBP') {" f)
  (write-line "    $tmpPng = [System.IO.Path]::ChangeExtension($outPath, '.tmp_webp.png')" f)
  (write-line "    $dst.Save($tmpPng, [System.Drawing.Imaging.ImageFormat]::Png)" f)
  (write-line "    $dst.Dispose()" f)
  (write-line "    $done = $false" f)
  (write-line "    if (-not $done -and (Get-Command cwebp -ErrorAction SilentlyContinue)) {" f)
  (write-line "      & cwebp -q 92 -quiet $tmpPng -o $outPath" f)
  (write-line "      if (Test-Path $outPath) { $done = $true }" f)
  (write-line "    }" f)
  (write-line "    if (-not $done -and (Get-Command ffmpeg -ErrorAction SilentlyContinue)) {" f)
  (write-line "      & ffmpeg -y -loglevel error -i $tmpPng -quality 92 $outPath" f)
  (write-line "      if (Test-Path $outPath) { $done = $true }" f)
  (write-line "    }" f)
  (write-line "    if (-not $done) {" f)
  (write-line "      foreach ($pyCmd in @('python', 'py')) {" f)
  (write-line "        if (-not $done -and (Get-Command $pyCmd -ErrorAction SilentlyContinue)) {" f)
  (write-line "          $pyCode = \"from PIL import Image; Image.open(r'\" + $tmpPng + \"').save(r'\" + $outPath + \"', 'WEBP', quality=92, method=6)\"" f)
  (write-line "          & $pyCmd -c $pyCode 2>$null" f)
  (write-line "          if (Test-Path $outPath) { $done = $true }" f)
  (write-line "        }" f)
  (write-line "      }" f)
  (write-line "    }" f)
  (write-line "    if ($done) {" f)
  (write-line "      Remove-Item $tmpPng -Force -ErrorAction SilentlyContinue" f)
  (write-line "      Set-Content -Path $statusPath -Value ('OK|' + $outW + 'x' + $outH + '|' + $outPath)" f)
  (write-line "    } else {" f)
  (write-line "      $fbPath = [System.IO.Path]::ChangeExtension($outPath, '.png')" f)
  (write-line "      Move-Item $tmpPng $fbPath -Force" f)
  (write-line "      Set-Content -Path $statusPath -Value ('FALLBACK_PNG|' + $outW + 'x' + $outH + '|' + $fbPath)" f)
  (write-line "    }" f)
  (write-line "  }" f)
  (write-line "} catch {" f)
  (write-line "  Set-Content -Path $statusPath -Value ('ERR|' + $_.Exception.Message)" f)
  (write-line "}" f)
  (close f)

  (setq statusLine nil)
  (if (not (vl-catch-all-error-p
             (setq wsh (vl-catch-all-apply 'vlax-create-object (list "WScript.Shell")))
           )
      )
    (progn
      (setq cmd (strcat "powershell.exe -NoProfile -ExecutionPolicy Bypass -File \"" psFile "\""))
      (vl-catch-all-apply 'vlax-invoke (list wsh 'Run cmd 0 :vlax-true))
      (vl-catch-all-apply 'vlax-release-object (list wsh))
    )
  )

  (if (findfile statusFile)
    (progn
      (setq f (open statusFile "r"))
      (setq statusLine (read-line f))
      (close f)
      (vl-file-delete statusFile)
    )
  )
  (if (findfile psFile) (vl-file-delete psFile))
  statusLine
)

(defun ez:OpenFolderExplorer (dirPath / wsh)
  (if (and dirPath (not (vl-catch-all-error-p
                          (setq wsh (vl-catch-all-apply 'vlax-create-object (list "WScript.Shell")))
                        )
                   )
      )
    (progn
      (vl-catch-all-apply 'vlax-invoke (list wsh 'Run (strcat "explorer.exe \"" dirPath "\"") 1 :vlax-false))
      (vl-catch-all-apply 'vlax-release-object (list wsh))
    )
  )
)

(defun ez:NextSmartName (curName / incName)
  ;; Pastikan nama berikutnya selalu berubah (jika tidak ada angka di akhir, tambahkan " 2")
  (setq incName (ez:AutoIncStr curName))
  (if (= incName curName)
    (strcat curName " 2")
    incName
  )
)

(defun ez:SortBatchItems (ss / i ent bBox p1 p2 midX midY h items sumH avgH rowTol
                          sortedY rows curRow refY item sortedRow flatRes
                         )
  ;; Mengurutkan daftar objek batch secara natural: Atas -> Bawah, Kiri -> Kanan
  (setq i 0 items nil sumH 0.0)
  (repeat (sslength ss)
    (setq ent  (ssname ss i)
          bBox (ez:GetEntityBBox ent)
          i    (1+ i)
    )
    (if bBox
      (progn
        (setq p1    (car bBox)
              p2    (cadr bBox)
              midX  (* 0.5 (+ (car p1) (car p2)))
              midY  (* 0.5 (+ (cadr p1) (cadr p2)))
              h     (max 1e-3 (abs (- (cadr p2) (cadr p1))))
              sumH  (+ sumH h)
              items (cons (list ent bBox midX midY (ez:IsAxisRectPoly ent)) items)
        )
      )
    )
  )
  (if (not items)
    nil
    (progn
      (setq avgH    (/ sumH (float (length items)))
            rowTol  (* 0.5 avgH)
            sortedY (vl-sort items '(lambda (a b) (> (nth 3 a) (nth 3 b))))
            rows    nil
            curRow  nil
            refY    nil
      )
      (foreach item sortedY
        (if (or (not refY) (<= (abs (- refY (nth 3 item))) rowTol))
          (progn
            (if (not refY) (setq refY (nth 3 item)))
            (setq curRow (cons item curRow))
          )
          (progn
            (setq rows   (cons curRow rows)
                  curRow (list item)
                  refY   (nth 3 item)
            )
          )
        )
      )
      (if curRow (setq rows (cons curRow rows)))
      (setq rows (reverse rows)
            flatRes nil
      )
      (foreach curRow rows
        (setq sortedRow (vl-sort curRow '(lambda (a b) (< (nth 2 a) (nth 2 b)))))
        (foreach item sortedRow
          (setq flatRes (cons item flatRes))
        )
      )
      (reverse flatRes)
    )
  )
)

(defun ez:PlotSingleBBox (bBox isRect padVal fmtKey ext targetMax ctbName outDir baseName /
                          p1 p2 modW modH padPct padX padY plotP1 plotP2 ratio
                          fullPath u1 u2 orient media plotOk rawPng psRes
                         )
  ;; Eksekusi 1 pekerjaan plot (PDF atau Raster) untuk 1 Bounding Box
  (setq p1       (car bBox)
        p2       (cadr bBox)
        modW     (max 1e-3 (abs (- (car p2) (car p1))))
        modH     (max 1e-3 (abs (- (cadr p2) (cadr p1))))
        padPct   (/ (max 0.0 padVal) 100.0)
        padX     (* modW padPct)
        padY     (* modH padPct)
        plotP1   (list (- (car p1) padX) (- (cadr p1) padY) 0.0)
        plotP2   (list (+ (car p2) padX) (+ (cadr p2) padY) 0.0)
        ratio    (/ (max 1e-3 (- (car plotP2) (car plotP1)))
                    (max 1e-3 (- (cadr plotP2) (cadr plotP1))))
        fullPath (strcat outDir baseName ext)
  )

  ;; Buat Temp Bounding Box di layer Defpoints jika bukan kotak tunggal
  (if (not isRect)
    (ez:CreateTempDefpointsBox plotP1 plotP2)
  )

  ;; Konversi WCS -> UCS untuk koordinat Window -PLOT
  (setq u1     (trans plotP1 0 1)
        u2     (trans plotP2 0 1)
        orient (if (>= ratio 1.0) "_l" "_p")
  )

  (if (= fmtKey "PDF")
    (progn
      (setq media  (if (>= ratio 1.0)
                     "ISO full bleed A3 (420.00 x 297.00 MM)"
                     "ISO full bleed A3 (297.00 x 420.00 MM)"
                   )
            plotOk (ez:RunCommandPlot "DWG To PDF.pc3" media nil orient ctbName u1 u2 fullPath)
      )
      (ez:ReleaseTempPlotBox)
      (if plotOk
        (progn
          (ez:Log (strcat "PDF berhasil disimpan -> " fullPath) "S")
          T
        )
        (progn
          (ez:Log (strcat "Plot PDF gagal untuk '" baseName "'. Pastikan DWG To PDF.pc3 tersedia.") "E")
          nil
        )
      )
    )
    ;; Format Raster: JPG / PNG / PNG_TRANS / WEBP
    (progn
      (setq rawPng (vl-filename-mktemp "ezraw.png")
            media  (if (>= ratio 1.0)
                     "Sun Hi-Res (1600.00 x 1280.00 Pixels)"
                     "Sun Hi-Res (1280.00 x 1600.00 Pixels)"
                   )
            plotOk (ez:RunCommandPlot "PublishToWeb PNG.pc3" media T orient ctbName u1 u2 rawPng)
      )
      (ez:ReleaseTempPlotBox)
      (if plotOk
        (progn
          (setq psRes (ez:ProcessRasterPS rawPng fullPath fmtKey targetMax ratio))
          (if (findfile rawPng) (vl-file-delete rawPng))
          (cond
            ((and psRes (wcmatch psRes "OK|*"))
             (ez:Log (strcat "Plot " fmtKey " berhasil -> " psRes) "S")
             T
            )
            ((and psRes (wcmatch psRes "FALLBACK_PNG|*"))
             (ez:Log (strcat "Encoder WEBP tidak ditemukan -> disimpan sebagai PNG: " psRes) "I")
             T
            )
            (T
             (ez:Log (strcat "Post-process gambar gagal (" baseName "): " (if psRes psRes "PowerShell tidak merespon")) "E")
             nil
            )
          )
        )
        (progn
          (ez:Log (strcat "Plot raster gagal untuk '" baseName "'. Pastikan PublishToWeb PNG.pc3 tersedia.") "E")
          nil
        )
      )
    )
  )
)

(defun ez:RunSmartPlot (ezDoc / ss bBox isRect curPad dcl_file f dcl_id dclLoop dclRes
                        modeList fmtList resList ctbList modeIdx fmtIdx resIdx ctbIdx
                        fmtKey ext targetMax ctbName outDir curName pickedDir pickedTxt
                        batchItems item idx totalCnt okCnt loopSS loopActive
                       )
  (ez:Log "SMART AUTO-PLOT STUDIO (EZPLOT)" "H")
  (princ "\n  (INFO) Plot otomatis Single / Batch (temp Defpoints box) sesuai rasio -> JPG / PNG / PDF / WEBP.")

  ;; 1. Ambil seleksi awal (mendukung pre-selection PICKFIRST)
  (setq ss (ssget "_I"))
  (if (not ss)
    (progn
      (princ "\n  Pilih 1 atau banyak objek/kotak yang ingin di-plot: ")
      (setq ss (ssget))
    )
  )

  (if (or (not ss) (= (sslength ss) 0))
    (ez:Log "Batal: Tidak ada objek yang dipilih." "E")
    (progn
      ;; Muat nilai padding tersimpan secara konsisten (tidak pernah di-reset paksa ke 0)
      (setq curPad (if (numberp *ez-mem:plotPad*) (float *ez-mem:plotPad*) 2.0))

      (if (= *ez-mem:plotDir* "")
        (setq *ez-mem:plotDir* (ez:EnsureTrailingSlash (getvar "DWGPREFIX")))
      )

      (setq modeList (list
                       (strcat "Single - Gabung " (itoa (sslength ss)) " objek jadi 1 gambar")
                       (strcat "Batch Per-Objek - " (itoa (sslength ss)) " objek jadi " (itoa (sslength ss)) " gambar (Atas->Bawah)")
                       "Batch Loop - Pilih grup objek satu-per-satu"
                     )
            fmtList  '("JPG  - Gambar Standar (Rasio Pas)"
                       "PNG  - Lossless Background Putih"
                       "PNG  - Transparan (Tanpa Background)"
                       "PDF  - Vektor (DWG To PDF)"
                       "WEBP - Kompresi Web (Pillow/cwebp/ffmpeg)")
            resList  '("Rendah        (960 px  - Ringan)"
                       "Standar       (1600 px - Normal)"
                       "Tinggi        (2560 px - 2K Tajam)"
                       "Sangat Tinggi (4096 px - 4K Ultra)")
            ctbList  '("Warna Asli (acad.ctb)"
                       "Hitam Putih (monochrome.ctb)"
                       "Abu-abu (grayscale.ctb)"
                       "Tanpa CTB (None)")
      )

      ;; 2. Bangun DCL Dialog
      (setq dcl_file (vl-filename-mktemp "erz_plot.dcl"))
      (setq f (open dcl_file "w"))
      (write-line "erz_plot : dialog { label = \"Erzysh Smart Auto-Plot Studio (EZPLOT)\";" f)
      (write-line "  : boxed_column { label = \"Mode, Format & Kualitas Output\";" f)
      (write-line "    : popup_list { key = \"p_mode\"; label = \"Mode Plot:\"; edit_width = 40; }" f)
      (write-line "    : popup_list { key = \"p_fmt\"; label = \"Format File:\"; edit_width = 40; }" f)
      (write-line "    : popup_list { key = \"p_res\"; label = \"Resolusi:\"; edit_width = 40; }" f)
      (write-line "    : popup_list { key = \"p_ctb\"; label = \"Plot Style:\"; edit_width = 40; }" f)
      (write-line "    : edit_box { key = \"p_pad\"; label = \"Margin Padding (%):\"; edit_width = 10; }" f)
      (write-line "  }" f)
      (write-line "  : boxed_column { label = \"Tujuan Penyimpanan\";" f)
      (write-line "    : row {" f)
      (write-line "      : edit_box { key = \"p_name\"; label = \"Nama File:\"; edit_width = 28; }" f)
      (write-line "      : button { key = \"btn_pick_name\"; label = \"Pick Teks\"; fixed_width = true; width = 11; }" f)
      (write-line "    }" f)
      (write-line "    : row {" f)
      (write-line "      : edit_box { key = \"p_dir\"; label = \"Folder:\"; edit_width = 28; }" f)
      (write-line "      : button { key = \"btn_dir\"; label = \"Browse...\"; fixed_width = true; width = 11; }" f)
      (write-line "    }" f)
      (write-line "    : toggle { key = \"p_open\"; label = \"Buka folder tujuan setelah selesai plot\"; }" f)
      (write-line "  }" f)
      (write-line "  spacer;" f)
      (write-line "  : row { alignment = centered;" f)
      (write-line "    : button { key = \"accept\"; label = \"Plot Sekarang\"; is_default = true; fixed_width = true; width = 18; }" f)
      (write-line "    : button { key = \"cancel\"; label = \"Batal\"; is_cancel = true; fixed_width = true; width = 14; }" f)
      (write-line "  }" f)
      (write-line "}" f)
      (close f)

      (setq dcl_id (load_dialog dcl_file))
      (if (< dcl_id 0)
        (progn (ez:Log "Dialog DCL EZPLOT gagal dimuat." "E") (vl-file-delete dcl_file))
        (progn
          (setq dclLoop T dclRes 0)
          (while dclLoop
            (if (new_dialog "erz_plot" dcl_id)
              (progn
                (start_list "p_mode") (mapcar 'add_list modeList) (end_list)
                (start_list "p_fmt") (mapcar 'add_list fmtList) (end_list)
                (start_list "p_res") (mapcar 'add_list resList) (end_list)
                (start_list "p_ctb") (mapcar 'add_list ctbList) (end_list)

                (set_tile "p_mode" *ez-mem:plotMode*)
                (set_tile "p_fmt" *ez-mem:plotFmt*)
                (set_tile "p_res" *ez-mem:plotRes*)
                (set_tile "p_ctb" *ez-mem:plotCtb*)
                (set_tile "p_pad" (rtos curPad 2 1))
                (set_tile "p_name" *ez-mem:plotPrefix*)
                (set_tile "p_dir" *ez-mem:plotDir*)
                (set_tile "p_open" *ez-mem:plotOpen*)

                (mode_tile "p_res" (if (= *ez-mem:plotFmt* "3") 1 0))

                (action_tile "p_fmt"
                  "(setq *ez-mem:plotFmt* $value) (mode_tile \"p_res\" (if (= $value \"3\") 1 0))"
                )
                (action_tile "btn_dir"
                  "(setq *ez-mem:plotMode* (get_tile \"p_mode\") *ez-mem:plotFmt* (get_tile \"p_fmt\") *ez-mem:plotRes* (get_tile \"p_res\") *ez-mem:plotCtb* (get_tile \"p_ctb\") curPad (max 0.0 (atof (get_tile \"p_pad\"))) *ez-mem:plotPad* curPad *ez-mem:plotPrefix* (get_tile \"p_name\") *ez-mem:plotDir* (get_tile \"p_dir\") *ez-mem:plotOpen* (get_tile \"p_open\")) (done_dialog 2)"
                )
                (action_tile "btn_pick_name"
                  "(setq *ez-mem:plotMode* (get_tile \"p_mode\") *ez-mem:plotFmt* (get_tile \"p_fmt\") *ez-mem:plotRes* (get_tile \"p_res\") *ez-mem:plotCtb* (get_tile \"p_ctb\") curPad (max 0.0 (atof (get_tile \"p_pad\"))) *ez-mem:plotPad* curPad *ez-mem:plotPrefix* (get_tile \"p_name\") *ez-mem:plotDir* (get_tile \"p_dir\") *ez-mem:plotOpen* (get_tile \"p_open\")) (done_dialog 3)"
                )
                (action_tile "accept"
                  "(setq *ez-mem:plotMode* (get_tile \"p_mode\") *ez-mem:plotFmt* (get_tile \"p_fmt\") *ez-mem:plotRes* (get_tile \"p_res\") *ez-mem:plotCtb* (get_tile \"p_ctb\") curPad (max 0.0 (atof (get_tile \"p_pad\"))) *ez-mem:plotPad* curPad *ez-mem:plotPrefix* (get_tile \"p_name\") *ez-mem:plotDir* (get_tile \"p_dir\") *ez-mem:plotOpen* (get_tile \"p_open\")) (done_dialog 1)"
                )
                (action_tile "cancel" "(done_dialog 0)")

                (setq dclRes (start_dialog))
                (cond
                  ((= dclRes 2)
                   (setq pickedDir (ez:PickFolderShell "Pilih Folder Output EZPLOT"))
                   (if pickedDir
                     (setq *ez-mem:plotDir* (ez:EnsureTrailingSlash pickedDir))
                   )
                  )
                  ((= dclRes 3)
                   (setq pickedTxt (ez:PickTextAsName "\n  Klik TEXT/MTEXT/LEADER/MLEADER/ATTRIB untuk Nama File Plot: "))
                   (if pickedTxt
                     (setq *ez-mem:plotPrefix* pickedTxt)
                   )
                  )
                  (T
                   (setq dclLoop nil)
                  )
                )
              )
              (setq dclLoop nil dclRes 0)
            )
          )
          (unload_dialog dcl_id)
          (vl-file-delete dcl_file)

          ;; 3. Eksekusi Plot (Single / Batch Per-Objek / Batch Loop)
          (if (= dclRes 1)
            (progn
              (setq *ez-mem:plotPad* curPad
                    modeIdx   (atoi *ez-mem:plotMode*)
                    fmtIdx    (atoi *ez-mem:plotFmt*)
                    resIdx    (atoi *ez-mem:plotRes*)
                    ctbIdx    (atoi *ez-mem:plotCtb*)
                    fmtKey    (nth fmtIdx '("JPG" "PNG" "PNG_TRANS" "PDF" "WEBP"))
                    ext       (nth fmtIdx '(".jpg" ".png" ".png" ".pdf" ".webp"))
                    targetMax (nth resIdx '(960 1600 2560 4096))
                    ctbName   (nth ctbIdx '("acad.ctb" "monochrome.ctb" "grayscale.ctb" "."))
                    outDir    (ez:EnsureTrailingSlash *ez-mem:plotDir*)
                    curName   (ez:SanitizeViewName *ez-mem:plotPrefix*)
                    okCnt     0
              )
              (if (= curName "") (setq curName "Plot 1"))

              (cond
                ;; MODE 0: SINGLE (gabung semua seleksi jadi 1 gambar)
                ((= modeIdx 0)
                 (setq bBox   (ez:GetSelectionBBox ss)
                       isRect (and (= (sslength ss) 1) (ez:IsAxisRectPoly (ssname ss 0)))
                 )
                 (if bBox
                   (if (ez:PlotSingleBBox bBox isRect curPad fmtKey ext targetMax ctbName outDir curName)
                     (progn
                       (setq okCnt 1)
                       (setq *ez-mem:plotPrefix* (ez:NextSmartName curName))
                     )
                   )
                   (ez:Log "Gagal membaca Bounding Box objek terpilih." "E")
                 )
                )

                ;; MODE 1: BATCH PER-OBJEK / PER-KOTAK (urut Atas->Bawah, Kiri->Kanan)
                ((= modeIdx 1)
                 (setq batchItems (ez:SortBatchItems ss)
                       totalCnt   (length batchItems)
                       idx        1
                 )
                 (ez:Log (strcat "Memulai Batch Plot: " (itoa totalCnt) " objek (urutan Atas->Bawah, Kiri->Kanan)...") "I")
                 (foreach item batchItems
                   (princ (strcat "\n  [" (itoa idx) "/" (itoa totalCnt) "] Memproses '" curName ext "' ..."))
                   (if (ez:PlotSingleBBox (nth 1 item) (nth 4 item) curPad fmtKey ext targetMax ctbName outDir curName)
                     (setq okCnt (1+ okCnt))
                   )
                   (setq curName (ez:NextSmartName curName)
                         idx     (1+ idx)
                   )
                 )
                 (setq *ez-mem:plotPrefix* curName)
                 (ez:Log (strcat "Batch Plot Selesai! " (itoa okCnt) " dari " (itoa totalCnt) " file berhasil dibuat.") "S")
                )

                ;; MODE 2: BATCH LOOP INTERAKTIF (pilih objek/grup satu-per-satu)
                ((= modeIdx 2)
                 (setq loopSS     ss
                       loopActive T
                       idx        1
                 )
                 (while loopActive
                   (setq bBox   (ez:GetSelectionBBox loopSS)
                         isRect (and (= (sslength loopSS) 1) (ez:IsAxisRectPoly (ssname loopSS 0)))
                   )
                   (if bBox
                     (progn
                       (princ (strcat "\n  [Loop #" (itoa idx) "] Memproses '" curName ext "' ..."))
                       (if (ez:PlotSingleBBox bBox isRect curPad fmtKey ext targetMax ctbName outDir curName)
                         (setq okCnt (1+ okCnt))
                       )
                       (setq curName (ez:NextSmartName curName)
                             idx     (1+ idx)
                       )
                     )
                     (ez:Log "Bounding Box grup ini gagal dibaca, dilewati." "E")
                   )
                   (princ (strcat "\n  Pilih objek/grup berikutnya untuk '" curName ext "' (tekan ENTER/ESC untuk selesai): "))
                   (setq loopSS (ssget))
                   (if (or (not loopSS) (= (sslength loopSS) 0))
                     (setq loopActive nil)
                   )
                 )
                 (setq *ez-mem:plotPrefix* curName)
                 (ez:Log (strcat "Batch Loop Selesai! Total " (itoa okCnt) " file berhasil dibuat.") "S")
                )
              )

              (if (and (> okCnt 0) (= *ez-mem:plotOpen* "1"))
                (ez:OpenFolderExplorer outDir)
              )
            )
          )
        )
      )
    )
  )
)

;; ==============================================================================
;; [ SECTION 8: ARCH BRIDGE & STRUCTURAL TRUSS SUITE (2D & 3D) ]
;; ==============================================================================

;; --- 8.0: TURBO GEOMETRY, ENTITY CREATION & INTERSECTION HELPERS ---

(defun ez:MakeLWPoly (pts layer color closed / hdr vtxLst) 
  ;; [OPTIMIZED O(N)] Membuat LWPOLYLINE tanpa nested append O(N^2)
  (if (>= (length pts) 2) 
    (progn 
      (setq hdr (ez:EntAppendProps 
                  (list '(0 . "LWPOLYLINE") 
                        '(100 . "AcDbEntity") 
                        '(100 . "AcDbPolyline") 
                        (cons 90 (length pts)) 
                        (cons 70 (if closed 1 0))
                  )
                  layer
                  color
                )
            vtxLst (mapcar '(lambda (p) (list 10 (float (car p)) (float (cadr p)))) 
                           pts
                   )
      )
      (entmakex (append hdr vtxLst))
    )
  )
)

(defun ez:MakeLine (p1 p2 layer color / lst) 
  (if (and p1 p2 (> (distance p1 p2) ez:K_DIST_TOL)) 
    (entmakex 
      (ez:EntAppendProps 
        (list '(0 . "LINE") 
              '(100 . "AcDbEntity") 
              '(100 . "AcDbLine") 
              (cons 10 (ez:Ensure3D p1)) 
              (cons 11 (ez:Ensure3D p2))
        )
        layer
        color
      )
    )
  )
)

(defun ez:Make3DFace (p1 p2 p3 p4 layer color / lst) 
  ;; Membuat 3DFACE 4-titik (Shell/Area di SAP2000) dengan seluruh tepi terlihat
  (if (and p1 p2 p3 p4) 
    (entmakex 
      (ez:EntAppendProps 
        (list '(0 . "3DFACE") 
              '(100 . "AcDbEntity") 
              '(100 . "AcDbFace") 
              (cons 10 (ez:Ensure3D p1)) 
              (cons 11 (ez:Ensure3D p2)) 
              (cons 12 (ez:Ensure3D p3)) 
              (cons 13 (ez:Ensure3D p4)) 
              '(70 . 0)
        )
        layer
        color
      )
    )
  )
)

(defun ez:MakePoint (pt layer color / lst) 
  (if pt 
    (entmakex 
      (ez:EntAppendProps 
        (list '(0 . "POINT") 
              '(100 . "AcDbEntity") 
              '(100 . "AcDbPoint") 
              (cons 10 (ez:Ensure3D pt))
        )
        layer
        color
      )
    )
  )
)

(defun ez:GetProbeLine (p1 p2 / ed) 
  ;; [TURBO REUSABLE PROBE] Menggunakan 1 entitas LINE sementara yang di-update via entmod
  (setq p1 (ez:Ensure3D p1)
        p2 (ez:Ensure3D p2)
  )
  (if (and *ez:probeEnt* (setq ed (entget *ez:probeEnt*))) 
    (progn 
      (setq ed (subst (cons 10 p1) (assoc 10 ed) ed)
            ed (subst (cons 11 p2) (assoc 11 ed) ed)
      )
      (entmod ed)
      *ez:probeVla*
    )
    (progn 
      (setq *ez:probeEnt* (entmakex (list '(0 . "LINE") (cons 10 p1) (cons 11 p2)))
            *ez:probeVla* (if *ez:probeEnt* 
                            (vlax-ename->vla-object *ez:probeEnt*)
                            nil
                          )
      )
      *ez:probeVla*
    )
  )
)

(defun ez:GetPointAtX (vlaCurve xVal refPt / probeObj intVar k cand bestPt minDist) 
  (setq probeObj (ez:GetProbeLine (list xVal -1e6 0.0) (list xVal 1e6 0.0))
        intVar   (if probeObj 
                   (vl-catch-all-apply 'vlax-invoke 
                                       (list vlaCurve 
                                             'IntersectWith
                                             probeObj
                                             acExtendNone
                                       )
                   )
                   nil
                 )
  )
  (if (and intVar (not (vl-catch-all-error-p intVar)) (>= (length intVar) 3)) 
    (progn 
      (setq k       0
            bestPt  nil
            minDist 1e99
      )
      (while (< k (length intVar)) 
        (setq cand (list (nth k intVar) (nth (1+ k) intVar) (nth (+ k 2) intVar)))
        (if refPt 
          (if (< (distance cand refPt) minDist) 
            (setq minDist (distance cand refPt)
                  bestPt  cand
            )
          )
          (if (or (not bestPt) (> (cadr cand) (cadr bestPt))) 
            (setq bestPt cand)
          )
        )
        (setq k (+ k 3))
      )
      bestPt
    )
    nil
  )
)

(defun ez:IntersectCurveRayAngle (vlaCurve basePt angRad / pFar probeObj intVar k 
                                  cand bestPt minDist dist
                                 ) 
  (setq pFar     (polar basePt angRad 1e6)
        probeObj (ez:GetProbeLine basePt pFar)
        intVar   (if probeObj 
                   (vl-catch-all-apply 'vlax-invoke 
                                       (list vlaCurve 
                                             'IntersectWith
                                             probeObj
                                             acExtendNone
                                       )
                   )
                   nil
                 )
  )
  (if (and intVar (not (vl-catch-all-error-p intVar)) (>= (length intVar) 3)) 
    (progn 
      (setq k       0
            bestPt  nil
            minDist 1e99
      )
      (while (< k (length intVar)) 
        (setq cand (list (nth k intVar) (nth (1+ k) intVar) (nth (+ k 2) intVar))
              dist (distance basePt cand)
        )
        (if (and (> dist 1e-4) (< dist minDist)) 
          (setq minDist dist
                bestPt  cand
          )
        )
        (setq k (+ k 3))
      )
      bestPt
    )
    nil
  )
)

(defun ez:SampleCurvePoints (ent nSeg method / totalLen step i dist pt pts pStart 
                             pEnd xStart xEnd dx xCur vlaCurve bestPt
                            ) 
  (setq totalLen (vlax-curve-getDistAtParam ent (vlax-curve-getEndParam ent))
        pStart   (vlax-curve-getStartPoint ent)
        pEnd     (vlax-curve-getEndPoint ent)
        pts      nil
  )
  (if (> (car pStart) (car pEnd)) 
    (setq pt     pStart
          pStart pEnd
          pEnd   pt
    )
  )

  (if (= method "HorizontalProj") 
    (progn 
      (setq xStart   (car pStart)
            xEnd     (car pEnd)
            dx       (/ (- xEnd xStart) (float nSeg))
            vlaCurve (vlax-ename->vla-object ent)
            pts      (list pStart)
            i        1
      )
      (while (< i nSeg) 
        (setq xCur   (+ xStart (* i dx))
              bestPt (ez:GetPointAtX vlaCurve xCur (car pts))
        )
        (if bestPt 
          (setq pts (cons bestPt pts))
          (setq pts (cons 
                      (vlax-curve-getPointAtDist ent 
                                                 (* totalLen (/ (float i) nSeg))
                      )
                      pts
                    )
          )
        )
        (setq i (1+ i))
      )
      (ez:ReleaseProbe)
      (setq pts (reverse (cons pEnd pts)))
    )
    (progn 
      (setq step (/ totalLen (float nSeg))
            i    0
      )
      (while (<= i nSeg) 
        (setq dist (if (= i nSeg) totalLen (* i step))
              pt   (vlax-curve-getPointAtDist ent dist)
        )
        (if pt (setq pts (cons pt pts)))
        (setq i (1+ i))
      )
      (setq pts (reverse pts))
      (if (> (car (car pts)) (car (last pts))) 
        (setq pts (reverse pts))
      )
    )
  )
  pts
)

;; --- 8.1: EZA — CURVE TO JAGGED / SEGMENTED CONVERTER ---

(defun ez:RunJagged (ezDoc / ss nSeg method outType delOrig addNodes i ent ed lay col 
                     pts pCur pNext
                    ) 
  (ez:Log "CURVE TO JAGGED / SEGMENTED CONVERTER (EZA)" "H")
  (princ "\n  (INFO) Mengubah kurva melengkung (Arc/Spline/Polyline) menjadi segmen lurus patah-patah.")

  (princ "\n 1.) Pilih objek lengkung (ARC, CIRCLE, SPLINE, ELLIPSE, POLYLINE): ")
  (setq ss (ssget '((0 . "ARC,CIRCLE,SPLINE,ELLIPSE,LWPOLYLINE,POLYLINE"))))

  (if ss 
    (progn 
      (setq nSeg (ez:GetIntDefault "\n 2.) Masukkan Jumlah Segmen Pembagi" '*ez-mem:segCount* 0))

      (initget "ArcLength HorizontalProj")
      (princ "\n     Opsi Metode: ArcLength = Panjang busur sama rata | HorizontalProj = Jarak horizontal Delta-X sama rata")
      (setq method (getkword "\n 3.) Metode Pembagian Segmen [ArcLength/HorizontalProj] <ArcLength>: "))
      (if (not method) (setq method "ArcLength"))

      (initget "Polyline Lines")
      (princ "\n     Opsi Format: Lines = Terpisah per batang (cocok untuk SAP2000) | Polyline = Garis menyatu")
      (setq outType (getkword "\n 4.) Format Hasil [Lines/Polyline] <Lines>: "))
      (if (not outType) (setq outType "Lines"))

      (initget "Yes No")
      (setq addNodes (getkword "\n 5.) Tambahkan titik Node (POINT) pada setiap buhul/joint? [Yes/No] <No>: "))
      (if (not addNodes) (setq addNodes "No"))

      (initget "Yes No")
      (setq delOrig (getkword "\n 6.) Hapus kurva lengkung asli setelah dikonversi? [Yes/No] <Yes>: "))
      (if (not delOrig) (setq delOrig "Yes"))

      (setq i 0)
      (while (< i (sslength ss)) 
        (setq ent (ssname ss i)
              ed  (entget ent)
              lay (cdr (assoc 8 ed))
              col (cdr (assoc 62 ed))
              pts (ez:SampleCurvePoints ent nSeg method)
        )
        (if (and pts (>= (length pts) 2)) 
          (progn 
            (if (= outType "Polyline") 
              (ez:MakeLWPoly pts lay col nil)
              (mapcar '(lambda (pCur pNext) (ez:MakeLine pCur pNext lay col)) 
                      pts
                      (cdr pts)
              )
            )
            (if (= addNodes "Yes") 
              (foreach p pts (ez:MakePoint p lay col))
            )
            (if (= delOrig "Yes") (entdel ent))
          )
        )
        (setq i (1+ i))
      )
      (ez:ReleaseProbe)
      (ez:Log 
        (strcat (itoa (sslength ss)) 
                " kurva berhasil dikonversi menjadi "
                (itoa nSeg)
                " segmen patah ("
                outType
                ")."
        )
        "S"
      )
    )
    (ez:Log "Batal: Tidak ada kurva lengkung yang dipilih." "E")
  )
)

;; ==============================================================================
;; [ SECTION 8.2 s/d 8.8: WORKFLOW BARU (EZDG -> EZAG -> EZH -> EZ3D -> EZB3D) ]
;; ==============================================================================

(defun ez:MakeTempChainPoly (ss / pts) 
  ;; Menggabungkan sekumpulan LINE / Kurva bersegmen menjadi 1 LWPOLYLINE sementara
  ;; agar fungsi IntersectWith pada EZH & EZTZ bekerja penuh dari ujung ke ujung bentang
  (setq pts (ez:Extract3DNodesFromSS ss T))
  (if (and pts (>= (length pts) 2)) 
    (list (ez:MakeLWPoly pts "0" nil nil) pts)
    nil
  )
)

;; --- 8.2: EZAG — PARABOLIC / CIRCULAR ARCH GENERATOR (AUTO-SYNC DENGAN EZDG) ---

(defun ez:RunArchGen (ezDoc / p1 p2 span rise nSeg archType outType tieDeck ux uy nx 
                      ny i tVal xLocal yLocal pt pts deckPts R yc archLay
                     ) 
  (ez:Log "2D STRUCTURAL ARCH GENERATOR (PARABOLIC / CIRCULAR) (EZAG v3.9)" "H")
  (princ "\n  (INFO) Membuat busur pelengkung 2D + Tie-Beam bersegmen pada layer 'Rangka Utama'.")
  (princ "\n         Tekan ENTER pada Titik ke-2 jika ingin langsung memakai Panjang Bentang dari EZDG!")
  (ez:EnsureBridgeLayers)

  (setq p1 (getpoint "\n 1.) Klik Titik Tumpuan Kiri Pelengkung 2D (Start Point): "))
  (if p1 
    (progn 
      (setq p2 (getpoint p1 
                         (strcat "\n 2.) Klik Titik Tumpuan Kanan (atau ENTER = pakai Bentang L=" 
                                 (rtos *ez-mem:bridgeSpan* 2 2)
                                 "): "
                         )
               )
      )
      (if (not p2) 
        (setq p2 (list (+ (car p1) *ez-mem:bridgeSpan*) (cadr p1) (caddr p1)))
      )
    )
  )

  (if (and p1 p2 (> (setq span (distance p1 p2)) 1e-4)) 
    (progn 
      (if (> (car p1) (car p2)) 
        (setq pt p1
              p1 p2
              p2 pt
        )
      )
      (setq *ez-mem:bridgeSpan* span)

      (setq rise (ez:GetDistDefault (strcat "\n 3.) Masukkan Tinggi Puncak Pelengkung / Crown Rise (f) (Bentang L=" 
                                            (rtos span 2 2)
                                            ")"
                                    ) 
                                    '*ez-mem:archRise* 
                                    0.0
                 )
            nSeg (ez:GetIntDefault "\n 4.) Masukkan Jumlah Segmen / Panel Pelengkung & Tie-Beam" '*ez-mem:segCount* 1)
      )
      (setq *ez-mem:secDist* (/ span (float nSeg)))

      (initget "Parabolic Circular")
      (setq archType (getkword "\n 5.) Bentuk Geometri Pelengkung [Parabolic/Circular] <Parabolic>: "))
      (if (not archType) (setq archType "Parabolic"))

      (initget "Lines Polyline")
      (setq outType (getkword "\n 6.) Format Elemen Pelengkung [Lines/Polyline] <Lines>: "))
      (if (not outType) (setq outType "Lines"))

      (initget "Yes No")
      (setq tieDeck (getkword "\n 7.) Gambar juga Tie-Beam Bawah 2D (untuk referensi Hanger EZH)? [Yes/No] <Yes>: "))
      (if (not tieDeck) (setq tieDeck "Yes"))

      (setq ux      (/ (- (car p2) (car p1)) span)
            uy      (/ (- (cadr p2) (cadr p1)) span)
            nx      (- uy)
            ny      ux
            pts     nil
            deckPts nil
            i       0
      )

      (if (= archType "Circular") 
        (setq R  (+ (/ (* span span) (* 8.0 rise)) (/ rise 2.0))
              yc (- rise R)
        )
      )

      (while (<= i nSeg) 
        (setq tVal   (/ (float i) (float nSeg))
              xLocal (* tVal span)
        )
        (if (= archType "Parabolic") 
          (setq yLocal (* 4.0 rise tVal (- 1.0 tVal)))
          (setq yLocal (+ yc 
                          (sqrt 
                            (max 0.0 (- (* R R) (expt (- xLocal (/ span 2.0)) 2)))
                          )
                       )
          )
        )
        (setq pt (list (+ (car p1) (* xLocal ux) (* yLocal nx)) 
                       (+ (cadr p1) (* xLocal uy) (* yLocal ny))
                       0.0
                 )
        )
        (setq pts (cons pt pts))
        (setq deckPts (cons 
                        (list (+ (car p1) (* xLocal ux)) 
                              (+ (cadr p1) (* xLocal uy))
                              0.0
                        )
                        deckPts
                      )
        )
        (setq i (1+ i))
      )
      (setq pts     (reverse pts)
            deckPts (reverse deckPts)
            archLay "Rangka Utama"
      )

      (if (= outType "Polyline") 
        (ez:MakeLWPoly pts archLay nil nil)
        (mapcar '(lambda (a b) (ez:MakeLine a b archLay nil)) pts (cdr pts))
      )

      (if (= tieDeck "Yes") 
        (mapcar '(lambda (a b) (ez:MakeLine a b archLay nil)) 
                deckPts
                (cdr deckPts)
        )
      )

      (ez:Log 
        (strcat "Pelengkung 2D " 
                archType
                " (L="
                (rtos span 2 2)
                ", f="
                (rtos rise 2 2)
                ", "
                (itoa nSeg)
                " segmen) berhasil dibuat pada layer 'Rangka Utama'!"
        )
        "S"
      )
    )
    (ez:Log "Batal: Input titik tumpuan tidak valid." "E")
  )
)

;; --- 8.3: EZTZ — ARCH TRUSS WEB / BRACING GENERATOR (MULTI-SEGMENT SUPPORT) ---

(defun ez:RunTrussWeb (ezDoc / ssTop ssBot topChain botChain entTop entBot nSeg 
                       method trussType drawVerts ptsTop ptsBot i curLay midIdx t1 t2 
                       b1 b2
                      ) 
  (ez:Log "2D ARCH TRUSS WEB / BRACING GENERATOR (EZTZ v3.9)" "H")
  (princ "\n  (INFO) Mengisi batang web rangka (Warren/Pratt/Howe/Cross) pada layer 'Rangka Utama'.")
  (ez:EnsureBridgeLayers)

  (princ "\n 1.) Blok / Pilih Seluruh Garis TOP CHORD (Busur Atas): ")
  (setq ssTop (ssget '((0 . "LINE,LWPOLYLINE,POLYLINE,ARC,SPLINE"))))
  (if ssTop 
    (progn 
      (princ "\n 2.) Blok / Pilih Seluruh Garis BOTTOM CHORD (Busur Bawah / Tie-Beam): ")
      (setq ssBot (ssget '((0 . "LINE,LWPOLYLINE,POLYLINE,ARC,SPLINE"))))
    )
  )

  (if (and ssTop ssBot) 
    (progn 
      (setq topChain (ez:MakeTempChainPoly ssTop)
            botChain (ez:MakeTempChainPoly ssBot)
      )
      (if (and topChain botChain) 
        (progn 
          (setq entTop (car topChain)
                entBot (car botChain)
          )
          (setq nSeg (ez:GetIntDefault "\n 3.) Masukkan Jumlah Panel Rangka" '*ez-mem:segCount* 0))

          (initget "Warren Pratt Howe Cross VerticalOnly")
          (setq trussType (getkword 
                            (strcat "\n 4.) Pilih Pola Rangka [Warren/Pratt/Howe/Cross/VerticalOnly] <" 
                                    *ez-mem:trussType*
                                    ">: "
                            )
                          )
          )
          (if trussType 
            (setq *ez-mem:trussType* trussType)
            (setq trussType *ez-mem:trussType*)
          )

          (initget "HorizontalProj ArcLength")
          (setq method (getkword "\n 5.) Metode Penyelarasan Titik Buhul [HorizontalProj/ArcLength] <HorizontalProj>: "))
          (if (not method) (setq method "HorizontalProj"))

          (if (= trussType "Warren") 
            (progn 
              (initget "Yes No")
              (setq drawVerts (getkword "\n 6.) Tambahkan batang Vertikal pada setiap buhul Warren? [Yes/No] <No>: "))
              (if (not drawVerts) (setq drawVerts "No"))
            )
            (setq drawVerts "Yes")
          )

          (setq ptsTop (ez:SampleCurvePoints entTop nSeg method)
                ptsBot (ez:SampleCurvePoints entBot nSeg method)
                curLay "Rangka Utama"
                midIdx (/ nSeg 2.0)
          )

          (if (and entTop (entget entTop)) (entdel entTop))
          (if (and entBot (entget entBot)) (entdel entBot))

          (if (= drawVerts "Yes") 
            (mapcar '(lambda (b tPt) (ez:MakeLine b tPt curLay nil)) 
                    ptsBot
                    ptsTop
            )
          )

          (setq i 0)
          (while (< i nSeg) 
            (setq t1 (nth i ptsTop)
                  t2 (nth (1+ i) ptsTop)
                  b1 (nth i ptsBot)
                  b2 (nth (1+ i) ptsBot)
            )
            (cond 
              ((= trussType "Warren")
               (if (= (rem i 2) 0) 
                 (ez:MakeLine b1 t2 curLay nil)
                 (ez:MakeLine t1 b2 curLay nil)
               )
              )
              ((= trussType "Pratt")
               (if (< i midIdx) 
                 (ez:MakeLine t1 b2 curLay nil)
                 (ez:MakeLine b1 t2 curLay nil)
               )
              )
              ((= trussType "Howe")
               (if (< i midIdx) 
                 (ez:MakeLine b1 t2 curLay nil)
                 (ez:MakeLine t1 b2 curLay nil)
               )
              )
              ((= trussType "Cross")
               (ez:MakeLine b1 t2 curLay nil)
               (ez:MakeLine t1 b2 curLay nil)
              )
            )
            (setq i (1+ i))
          )
          (ez:ReleaseProbe)
          (ez:Log 
            (strcat "Web Rangka tipe '" 
                    trussType
                    "' ("
                    (itoa nSeg)
                    " panel) berhasil dibuat pada layer 'Rangka Utama'!"
            )
            "S"
          )
        )
        (ez:Log "Gagal menggabungkan segmen kurva yang dipilih." "E")
      )
    )
    (ez:Log "Batal: Top Chord dan Bottom Chord harus dipilih keduanya!" "E")
  )
)

;; --- 8.4: EZH — ADVANCED HANGER GENERATOR (MENDUKUNG TIE-BEAM & BUSUR BERSEGMEN) ---

(defun ez:RunHangers (ezDoc / ssArch ssDeck archChain deckChain entArch entDeck 
                      vlaArch vlaDeck deckNodes pStart pEnd xStart xEnd spanX 
                      hangerType divMethod secDist nSeg xJoints xCur i pD pA pA1 pA2 
                      curLay cnt outType endDiags polyPts pArchFirst pArchLast ang1 
                      ang2 rad1 rad2 addNodes
                     ) 
  (ez:Log 
    "ADVANCED ARCH HANGER GENERATOR (VERTICAL / NIELSEN / NETWORK) (EZH v3.9)"
    "H"
  )
  (princ "\n  (INFO) Membuat kabel penggantung (Hanger) pada layer 'Cable' (Warna 70).")
  (princ "\n         Mendukung pemilihan Busur & Tie-Beam yang terpecah menjadi banyak segmen LINE!")
  (ez:EnsureBridgeLayers)

  (princ "\n 1.) Blok Seluruh Segmen Busur Pelengkung Atas (ARCH): ")
  (setq ssArch (ssget '((0 . "LINE,LWPOLYLINE,POLYLINE,ARC,SPLINE"))))
  (if ssArch 
    (progn 
      (princ "\n 2.) Blok Seluruh Segmen Tie-Beam / Lantai Bawah 2D (DECK): ")
      (setq ssDeck (ssget '((0 . "LINE,LWPOLYLINE,POLYLINE,ARC,SPLINE"))))
    )
  )

  (if (and ssArch ssDeck) 
    (progn 
      (setq archChain (ez:MakeTempChainPoly ssArch)
            deckChain (ez:MakeTempChainPoly ssDeck)
      )
      (if (and archChain deckChain) 
        (progn 
          (setq entArch   (car archChain)
                entDeck   (car deckChain)
                deckNodes (cadr deckChain)
                vlaArch   (vlax-ename->vla-object entArch)
                vlaDeck   (vlax-ename->vla-object entDeck)
                pStart    (car deckNodes)
                pEnd      (last deckNodes)
                xStart    (car pStart)
                xEnd      (car pEnd)
                spanX     (- xEnd xStart)
                curLay    "Cable"
                cnt       0
          )

          (princ 
            (strcat "\n--- Bentang Total Lantai Terdeteksi: L = " 
                    (rtos spanX 2 2)
                    " ---"
            )
          )

          (initget "Vertical Nielsen Network Zigzag Silang")
          (setq hangerType (getkword 
                             (strcat "\n 3.) Pilih Tipe Hanger [Vertical/Nielsen/Network] <" 
                                     *ez-mem:hangerType*
                                     ">: "
                             )
                           )
          )
          (cond 
            ((= hangerType "Zigzag") (setq hangerType "Nielsen"))
            ((= hangerType "Silang") (setq hangerType "Network"))
            ((not hangerType) (setq hangerType *ez-mem:hangerType*))
          )
          (setq *ez-mem:hangerType* hangerType)

          (initget "PanelCount SectionDist")
          (setq divMethod (getkword 
                            (strcat "\n 4.) Metode Pembagian Titik Buhul Lantai [PanelCount/SectionDist] <" 
                                    *ez-mem:divMethod*
                                    ">: "
                            )
                          )
          )
          (if divMethod 
            (setq *ez-mem:divMethod* divMethod)
            (setq divMethod *ez-mem:divMethod*)
          )

          (setq xJoints nil)
          (if (= divMethod "SectionDist") 
            (progn 
              (setq secDist (ez:GetDistDefault "\n 5.) Masukkan Jarak Horizontal per Panel Lantai" '*ez-mem:secDist* 0.0))
              (setq xCur (+ xStart secDist))
              (while (< xCur (- xEnd 1e-4)) 
                (setq xJoints (cons xCur xJoints))
                (setq xCur (+ xCur secDist))
              )
              (setq xJoints (reverse xJoints))
            )
            (progn 
              (setq nSeg             (ez:GetIntDefault "\n 5.) Masukkan Jumlah Total Panel Pembagi Bentang" '*ez-mem:segCount* 1)
                    secDist          (/ spanX (float nSeg))
                    *ez-mem:secDist* secDist
                    i                1
              )
              (while (< i nSeg) 
                (setq xJoints (cons (+ xStart (* i secDist)) xJoints))
                (setq i (1+ i))
              )
              (setq xJoints (reverse xJoints))
            )
          )

          (cond 
            ((= hangerType "Vertical")
             (initget "Yes No")
             (setq addNodes (getkword "\n 6.) Tambahkan titik Node (POINT) di kedua ujung Hanger? [Yes/No] <No>: "))
             (if (not addNodes) (setq addNodes "No"))

             (foreach xJ xJoints 
               (setq pD (ez:GetPointAtX vlaDeck xJ nil)
                     pA (ez:GetPointAtX vlaArch xJ pD)
               )
               (if (and pD pA) 
                 (progn 
                   (if (ez:MakeLine pD pA curLay nil) (setq cnt (1+ cnt)))
                   (if (= addNodes "Yes") 
                     (progn (ez:MakePoint pD curLay nil) 
                            (ez:MakePoint pA curLay nil)
                     )
                   )
                 )
               )
             )
             (ez:Log 
               (strcat (itoa cnt) 
                       " Hanger Vertikal (jarak @"
                       (rtos secDist 2 2)
                       ") berhasil dibuat pada layer 'Cable'!"
               )
               "S"
             )
            )

            ((= hangerType "Nielsen")
             (initget "Lines Polyline")
             (setq outType (getkword "\n 6.) Format Hanger Miring [Lines/Polyline] <Lines>: "))
             (if (not outType) (setq outType "Lines"))

             (initget "No Yes")
             (setq endDiags (getkword "\n 7.) Hubungkan juga kabel miring dari ujung tumpuan kiri & kanan? [Yes/No] <No>: "))
             (if (not endDiags) (setq endDiags "No"))

             (initget "Yes No")
             (setq addNodes (getkword "\n 8.) Tambahkan titik Node (POINT) di tiap buhul? [Yes/No] <No>: "))
             (if (not addNodes) (setq addNodes "No"))

             (setq polyPts nil)

             (if (and (= endDiags "Yes") xJoints) 
               (progn 
                 (setq pArchFirst (ez:GetPointAtX 
                                    vlaArch
                                    (+ xStart (* 0.5 secDist))
                                    pStart
                                  )
                 )
                 (if pArchFirst 
                   (setq polyPts (cons pArchFirst (cons pStart polyPts)))
                 )
               )
             )

             (setq i 0)
             (while (< i (length xJoints)) 
               (setq xCur (nth i xJoints)
                     pD   (ez:GetPointAtX vlaDeck xCur nil)
               )
               (if pD 
                 (progn 
                   (setq polyPts (cons pD polyPts))
                   (if (= addNodes "Yes") (ez:MakePoint pD curLay nil))
                 )
               )
               (if (< i (1- (length xJoints))) 
                 (progn 
                   (setq pA (ez:GetPointAtX vlaArch (+ xCur (* 0.5 secDist)) pD))
                   (if pA 
                     (progn 
                       (setq polyPts (cons pA polyPts))
                       (if (= addNodes "Yes") (ez:MakePoint pA curLay nil))
                     )
                   )
                 )
               )
               (setq i (1+ i))
             )

             (if (and (= endDiags "Yes") xJoints) 
               (progn 
                 (setq pArchLast (ez:GetPointAtX 
                                   vlaArch
                                   (- xEnd (* 0.5 secDist))
                                   pEnd
                                 )
                 )
                 (if pArchLast 
                   (setq polyPts (cons pEnd (cons pArchLast polyPts)))
                 )
               )
             )

             (setq polyPts (reverse polyPts))

             (if (>= (length polyPts) 2) 
               (if (= outType "Polyline") 
                 (progn 
                   (ez:MakeLWPoly polyPts curLay nil nil)
                   (setq cnt (1- (length polyPts)))
                 )
                 (mapcar 
                   '(lambda (a b) 
                      (if (ez:MakeLine a b curLay nil) (setq cnt (1+ cnt)))
                    )
                   polyPts
                   (cdr polyPts)
                 )
               )
             )
             (ez:Log 
               (strcat "Hanger Nielsen Zigzag (" 
                       (itoa cnt)
                       " segmen pada layer 'Cable') berhasil dibuat!"
               )
               "S"
             )
            )

            ((= hangerType "Network")
             (princ "\n--- Referensi Sudut: 0 deg = Horizontal Kanan (X+), 90 deg = Vertikal Atas (Y+) ---")
             (setq ang1 (ez:GetRealDefault "\n 6.) Masukkan Sudut Kemiringan Kabel Arah Kanan-Atas (misal 60 derajat)" '*ez-mem:netAng1* 0.0))

             (setq ang2             (- 180.0 ang1)
                   *ez-mem:netAng2* ang2
             )
             (princ 
               (strcat "\n--- Sudut Kabel Pasangan Arah Kiri-Atas (Mirror) otomatis: " 
                       (rtos ang2 2 1)
                       " deg ---"
               )
             )

             (initget "Yes No")
             (setq addNodes (getkword "\n 7.) Tambahkan titik Node (POINT) di tiap ujung kabel? [Yes/No] <No>: "))
             (if (not addNodes) (setq addNodes "No"))

             (setq rad1 (ez:DegToRad ang1)
                   rad2 (ez:DegToRad ang2)
             )

             (foreach xJ xJoints 
               (setq pD (ez:GetPointAtX vlaDeck xJ nil))
               (if pD 
                 (progn 
                   (if (= addNodes "Yes") (ez:MakePoint pD curLay nil))

                   (setq pA1 (ez:IntersectCurveRayAngle vlaArch pD rad1))
                   (if pA1 
                     (progn 
                       (if (ez:MakeLine pD pA1 curLay nil) (setq cnt (1+ cnt)))
                       (if (= addNodes "Yes") (ez:MakePoint pA1 curLay nil))
                     )
                   )

                   (setq pA2 (ez:IntersectCurveRayAngle vlaArch pD rad2))
                   (if pA2 
                     (progn 
                       (if (ez:MakeLine pD pA2 curLay nil) (setq cnt (1+ cnt)))
                       (if (= addNodes "Yes") (ez:MakePoint pA2 curLay nil))
                     )
                   )
                 )
               )
             )
             (ez:Log 
               (strcat "Network Arch (" 
                       (itoa cnt)
                       " kabel menyilang pada layer 'Cable') berhasil dibuat!"
               )
               "S"
             )
            )
          )

          (ez:ReleaseProbe)
          (if (and entArch (entget entArch)) (entdel entArch))
          (if (and entDeck (entget entDeck)) (entdel entDeck))
        )
        (ez:Log "Gagal membaca rantai geometri Arch/Deck yang dipilih." "E")
      )
    )
    (ez:Log 
      "Batal: Objek Arch (Busur Atas) dan Deck (Tie-Beam Bawah) harus dipilih keduanya!"
      "E"
    )
  )
)

;; ==============================================================================
;; [ SECTION 8.5: EZ3D v3.9 — ERECT 2D ARCH ONTO EZDG 3D DECK (NO DUPLICATE TIE) ]
;; ==============================================================================

(defun ez:GetEntBBox (ent / ed typ p1 p2 p3 p4 minX minY minZ maxX maxY maxZ vlaObj 
                      minVar maxVar pt
                     ) 
  (if (and ent (setq ed (entget ent))) 
    (progn 
      (setq typ (cdr (assoc 0 ed)))
      (cond 
        ((= typ "LINE")
         (setq p1 (ez:Ensure3D (cdr (assoc 10 ed)))
               p2 (ez:Ensure3D (cdr (assoc 11 ed)))
         )
         (list 
           (list (min (car p1) (car p2)) 
                 (min (cadr p1) (cadr p2))
                 (min (caddr p1) (caddr p2))
           )
           (list (max (car p1) (car p2)) 
                 (max (cadr p1) (cadr p2))
                 (max (caddr p1) (caddr p2))
           )
         )
        )
        ((= typ "POINT")
         (setq p1 (ez:Ensure3D (cdr (assoc 10 ed))))
         (list p1 p1)
        )
        ((= typ "3DFACE")
         (setq p1 (ez:Ensure3D (cdr (assoc 10 ed)))
               p2 (ez:Ensure3D (cdr (assoc 11 ed)))
               p3 (ez:Ensure3D (cdr (assoc 12 ed)))
               p4 (ez:Ensure3D 
                    (if (assoc 13 ed) (cdr (assoc 13 ed)) (cdr (assoc 12 ed)))
                  )
         )
         (list 
           (list (min (car p1) (car p2) (car p3) (car p4)) 
                 (min (cadr p1) (cadr p2) (cadr p3) (cadr p4))
                 (min (caddr p1) (caddr p2) (caddr p3) (caddr p4))
           )
           (list (max (car p1) (car p2) (car p3) (car p4)) 
                 (max (cadr p1) (cadr p2) (cadr p3) (cadr p4))
                 (max (caddr p1) (caddr p2) (caddr p3) (caddr p4))
           )
         )
        )
        ((and (= typ "LWPOLYLINE") 
              (not 
                (vl-some '(lambda (x) (and (= (car x) 42) (/= (cdr x) 0.0))) ed)
              )
         )
         (setq minX 1e99
               minY 1e99
               maxX -1e99
               maxY -1e99
               minZ (if (assoc 38 ed) (float (cdr (assoc 38 ed))) 0.0)
               maxZ minZ
         )
         (foreach item ed 
           (if (= (car item) 10) 
             (setq pt   (cdr item)
                   minX (min minX (car pt))
                   minY (min minY (cadr pt))
                   maxX (max maxX (car pt))
                   maxY (max maxY (cadr pt))
             )
           )
         )
         (if (< minX 1e98) 
           (list (list minX minY minZ) (list maxX maxY maxZ))
           nil
         )
        )
        (T
         (setq vlaObj (vlax-ename->vla-object ent))
         (if 
           (not 
             (vl-catch-all-error-p 
               (vl-catch-all-apply 'vla-GetBoundingBox 
                                   (list vlaObj 'minVar 'maxVar)
               )
             )
           )
           (list (vlax-safearray->list minVar) (vlax-safearray->list maxVar))
           nil
         )
        )
      )
    )
    nil
  )
)

(defun ez:MergeBBox3D (b1 b2) 
  (list 
    (list (min (caar b1) (caar b2)) 
          (min (cadar b1) (cadar b2))
          (min (ez:BBoxMinZ b1) (ez:BBoxMinZ b2))
    )
    (list (max (caadr b1) (caadr b2)) 
          (max (cadadr b1) (cadadr b2))
          (max (ez:BBoxMaxZ b1) (ez:BBoxMaxZ b2))
    )
  )
)

(defun ez:BBoxOverlapXY (b1 b2 gap) 
  (not 
    (or (> (- (caar b1) gap) (+ (caadr b2) gap)) 
        (< (+ (caadr b1) gap) (- (caar b2) gap))
        (> (- (cadar b1) gap) (+ (cadadr b2) gap))
        (< (+ (cadadr b1) gap) (- (cadar b2) gap))
    )
  )
)

(defun ez:FindLeftSupportPt (entList / totalMinX totalMaxX span tolX minY bestPt 
                             bBoxList b p1
                            ) 
  (setq totalMinX 1e99
        totalMaxX -1e99
        bBoxList  nil
  )
  (foreach e entList 
    (if (setq b (ez:GetEntBBox e)) 
      (setq totalMinX (min totalMinX (caar b))
            totalMaxX (max totalMaxX (caadr b))
            bBoxList  (cons b bBoxList)
      )
    )
  )
  (setq span   (max 1.0 (- totalMaxX totalMinX))
        tolX   (* 0.02 span)
        minY   1e99
        bestPt nil
  )
  (foreach b bBoxList 
    (setq p1 (car b))
    (if (<= (abs (- (car p1) totalMinX)) tolX) 
      (if (< (cadr p1) minY) 
        (setq minY   (cadr p1)
              bestPt p1
        )
      )
    )
  )
  (if bestPt (ez:Ensure3D bestPt) (list totalMinX 0.0 0.0))
)

(defun ez:SS->EntList (ss / i lst) 
  (if ss 
    (progn 
      (setq i   (sslength ss)
            lst nil
      )
      (while (> i 0) 
        (setq i   (1- i)
              lst (cons (ssname ss i) lst)
        )
      )
      lst
    )
    nil
  )
)

(defun ez:MakeXRotTransMatrix (pBase pTarget angRad / c s bx by bz tx ty tz) 
  (setq pBase   (ez:Ensure3D pBase)
        pTarget (ez:Ensure3D pTarget)
        c       (cos angRad)
        s       (sin angRad)
        bx      (car pBase)
        by      (cadr pBase)
        bz      (caddr pBase)
        tx      (car pTarget)
        ty      (cadr pTarget)
        tz      (caddr pTarget)
  )
  (vlax-tmatrix 
    (list 
      (list 1.0 0.0 0.0 (+ tx (- bx)))
      (list 0.0 c (- s) (+ ty (- (* c by)) (* s bz)))
      (list 0.0 s c (+ tz (- (* s by)) (- (* c bz))))
      (list 0.0 0.0 0.0 1.0)
    )
  )
)

(defun ez:Is2DBottomTieBeam (ent baseY / b) 
  ;; Mengecek apakah elemen 2D adalah garis horizontal Tie-Beam di elevasi dasar Y = baseY
  (if (setq b (ez:GetEntBBox ent)) 
    (and (<= (abs (- (ez:BBoxMinY b) baseY)) 1e-2) 
         (<= (abs (- (ez:BBoxMaxY b) baseY)) 1e-2)
    )
    nil
  )
)

(defun ez:ErectOneTwinBridge (entList pBase pTarget tiltAng bridgeWid skipTie / 
                              angRad1 angRad2 pTarget2 mat1 mat2 baseY e vlaObj copy1 
                              copy2 cnt
                             ) 
  (setq pBase    (ez:Ensure3D pBase)
        pTarget  (ez:Ensure3D pTarget)
        baseY    (cadr pBase)
        angRad1  (ez:DegToRad (- 90.0 tiltAng))
        angRad2  (ez:DegToRad (+ 90.0 tiltAng))
        pTarget2 (list (car pTarget) 
                       (+ (cadr pTarget) bridgeWid)
                       (caddr pTarget)
                 )
        mat1     (ez:MakeXRotTransMatrix pBase pTarget angRad1)
        mat2     (ez:MakeXRotTransMatrix pBase pTarget2 angRad2)
        cnt      0
  )
  (foreach e entList 
    (if (and e (entget e)) 
      (if (not (and (= skipTie "Yes") (ez:Is2DBottomTieBeam e baseY))) 
        (progn 
          (setq vlaObj (vlax-ename->vla-object e))
          (setq copy1 (vla-Copy vlaObj))
          (vla-TransformBy copy1 mat1)
          (setq copy2 (vla-Copy vlaObj))
          (vla-TransformBy copy2 mat2)
          (setq cnt (1+ cnt))
        )
      )
    )
  )
  cnt
)

(defun ez:RunArch3D (ezDoc / selMode ss loopAct idx bridgeGroups gapTol baseMode 
                     tiltAng bridgeWid skipTie placeMode pBase1 pTarget1 pBaseCur 
                     pTargetCur dx dy dz arrayDir arrayDist modelItems item mEnts 
                     mBase erectedCnt
                    ) 
  (ez:Log "MULTI-ARCH 3D ERECTOR ONTO EZDG DECK (EZ3D v3.9)" "H")
  (princ "\n=========================================================================")
  (princ "\n  PANDUAN EZ3D (MENDIRIKAN RANGKA 2D KE ATAS LANTAI 3D EZDG):")
  (princ "\n  1. Blok Rangka 2D (Pelengkung EZAG + Hanger EZH).")
  (princ "\n  2. Pilih 'SkipTieBeam = Yes' jika lantai 3D sudah dibuat dengan EZDG")
  (princ "\n     (agar garis Tie-Beam bawah tidak double).")
  (princ "\n  3. Klik ujung Tumpuan Kiri-Depan (Y-Min) pada Lantai 3D EZDG!")
  (princ "\n=========================================================================")

  (initget "MultiPick AutoCluster Single")
  (setq selMode (getkword 
                  (strcat "\n 1.) Mode Seleksi Rangka 2D [MultiPick/AutoCluster/Single] <" 
                          *ez-mem:ez3dSelMode*
                          ">: "
                  )
                )
  )
  (if selMode 
    (setq *ez-mem:ez3dSelMode* selMode)
    (setq selMode *ez-mem:ez3dSelMode*)
  )

  (setq bridgeGroups nil)
  (cond 
    ((= selMode "MultiPick")
     (princ "\n--- (MODE MULTI-PICK) Blok Rangka 2D satu per satu (Tekan ENTER kosong jika sudah semua) ---")
     (setq idx     1
           loopAct T
     )
     (while loopAct 
       (princ 
         (strcat "\n>>> Blok Rangka Pelengkung 2D #" 
                 (itoa idx)
                 " (atau tekan ENTER jika selesai memilih): "
         )
       )
       (setq ss (ssget))
       (if ss 
         (setq bridgeGroups (cons (ez:SS->EntList ss) bridgeGroups)
               idx          (1+ idx)
         )
         (setq loopAct nil)
       )
     )
     (setq bridgeGroups (reverse bridgeGroups))
    )

    ((= selMode "AutoCluster")
     (setq gapTol (getdist 
                    (strcat "\n    Masukkan Jarak Kosong Minimum Antar-Gambar Rangka 2D <" 
                            (rtos *ez-mem:sapClusterGap* 2 2)
                            ">: "
                    )
                  )
     )
     (if (and gapTol (> gapTol 0.0)) 
       (setq *ez-mem:sapClusterGap* gapTol)
       (setq gapTol *ez-mem:sapClusterGap*)
     )
     (princ "\n>>> Blok SEMUA Rangka Pelengkung 2D sekaligus di layar: ")
     (setq ss (ssget))
     (if ss 
       (progn 
         (setq bridgeGroups (ez:ClusterGeneralSS ss gapTol))
         (ez:Log 
           (strcat "Otomatis terdeteksi " 
                   (itoa (length bridgeGroups))
                   " Rangka Pelengkung 2D terpisah!"
           )
           "I"
         )
       )
     )
    )

    ((= selMode "Single")
     (princ "\n>>> Blok seluruh elemen Rangka Pelengkung 2D (1 model): ")
     (setq ss (ssget))
     (if ss 
       (setq bridgeGroups (list (ez:SS->EntList ss)))
     )
    )
  )

  (if bridgeGroups 
    (progn 
      (initget "AutoLeft ManualPick")
      (setq baseMode (getkword 
                       (strcat "\n 2.) Penentuan Titik Tumpuan Kiri 2D [AutoLeft/ManualPick] <" 
                               *ez-mem:ez3dBaseMode*
                               ">: "
                       )
                     )
      )
      (if baseMode 
        (setq *ez-mem:ez3dBaseMode* baseMode)
        (setq baseMode *ez-mem:ez3dBaseMode*)
      )

      (setq modelItems nil
            idx        1
      )
      (foreach mEnts bridgeGroups 
        (if (= baseMode "ManualPick") 
          (setq mBase (getpoint 
                        (strcat "\n    Klik Titik Tumpuan Kiri (Base Point) untuk Rangka 2D #" 
                                (itoa idx)
                                ": "
                        )
                      )
          )
          (setq mBase (ez:FindLeftSupportPt mEnts))
        )
        (if (not mBase) (setq mBase (ez:FindLeftSupportPt mEnts)))
        (setq modelItems (cons (list mEnts (ez:Ensure3D mBase)) modelItems)
              idx        (1+ idx)
        )
      )
      (setq modelItems (reverse modelItems))

      (setq tiltAng   (ez:GetRealDefault "\n 3.) Sudut Kemiringan Pelengkung ke Dalam (0 = Tegak 90 deg)" '*ez-mem:tiltAng* nil)
            bridgeWid (ez:GetDistDefault (strcat "\n 4.) Masukkan Lebar Jembatan (Otomatis dari EZDG = " 
                                                 (rtos *ez-mem:bridgeWid* 2 2)
                                                 ")"
                                         ) 
                                         '*ez-mem:bridgeWid* 
                                         0.0
                      )
      )

      (princ "\n     (INFO) Pilih 'Yes' jika lantai 3D sudah dibuat via EZDG (agar Tie-Beam tidak double).")
      (initget "Yes No")
      (setq skipTie (getkword "\n 5.) Lewati (Jangan Copy) Tie-Beam Bawah 2D? [Yes/No] <Yes>: "))
      (if (not skipTie) (setq skipTie "Yes"))

      (if (> (length modelItems) 1) 
        (progn 
          (initget "KeepRelative InPlace AutoArray PickEach")
          (setq placeMode (getkword 
                            (strcat "\n 6.) Lokasi Penempatan " 
                                    (itoa (length modelItems))
                                    " Jembatan 3D [KeepRelative/InPlace/AutoArray/PickEach] <"
                                    *ez-mem:ez3dPlaceMode*
                                    ">: "
                            )
                          )
          )
          (if placeMode 
            (setq *ez-mem:ez3dPlaceMode* placeMode)
            (setq placeMode *ez-mem:ez3dPlaceMode*)
          )
        )
        (setq placeMode "PickEach")
      )

      (setq pBase1     (cadar modelItems)
            erectedCnt 0
            idx        1
      )

      (cond 
        ((= placeMode "KeepRelative")
         (setq pTarget1 (getpoint pBase1 
                                  "\n>>> Klik Titik Tumpuan Kiri-Depan (Y-Min) pada Lantai 3D EZDG #1: "
                        )
         )
         (if pTarget1 
           (progn 
             (setq pTarget1 (ez:Ensure3D pTarget1))
             (foreach item modelItems 
               (setq mEnts      (car item)
                     pBaseCur   (cadr item)
                     dx         (- (car pBaseCur) (car pBase1))
                     dy         (- (cadr pBaseCur) (cadr pBase1))
                     dz         (- (caddr pBaseCur) (caddr pBase1))
                     pTargetCur (list (+ (car pTarget1) dx) 
                                      (+ (cadr pTarget1) dy)
                                      (+ (caddr pTarget1) dz)
                                )
               )
               (ez:ErectOneTwinBridge mEnts pBaseCur pTargetCur tiltAng bridgeWid 
                                      skipTie
               )
               (setq erectedCnt (1+ erectedCnt)
                     idx        (1+ idx)
               )
             )
           )
         )
        )

        ((= placeMode "InPlace")
         (foreach item modelItems 
           (setq mEnts    (car item)
                 pBaseCur (cadr item)
           )
           (ez:ErectOneTwinBridge mEnts pBaseCur pBaseCur tiltAng bridgeWid skipTie)
           (setq erectedCnt (1+ erectedCnt))
         )
        )

        ((= placeMode "AutoArray")
         (setq pTarget1 (getpoint pBase1 
                                  "\n>>> Klik Titik Tumpuan Kiri-Depan (Y-Min) pada Lantai 3D EZDG #1: "
                        )
         )
         (if pTarget1 
           (progn 
             (setq pTarget1 (ez:Ensure3D pTarget1))
             (initget "Y X")
             (setq arrayDir (getkword "\n    Arah Barisan Jembatan [Y/X] <Y>: "))
             (if (not arrayDir) (setq arrayDir "Y"))

             (setq arrayDist (getdist 
                               (strcat "\n    Masukkan Jarak Antar-Jembatan (As-ke-As) <" 
                                       (rtos *ez-mem:ez3dArrayDist* 2 2)
                                       ">: "
                               )
                             )
             )
             (if (and arrayDist (> arrayDist 0.0)) 
               (setq *ez-mem:ez3dArrayDist* arrayDist)
               (setq arrayDist *ez-mem:ez3dArrayDist*)
             )

             (setq idx 0)
             (foreach item modelItems 
               (setq mEnts      (car item)
                     pBaseCur   (cadr item)
                     pTargetCur (if (= arrayDir "Y") 
                                  (list (car pTarget1) 
                                        (+ (cadr pTarget1) (* idx arrayDist))
                                        (caddr pTarget1)
                                  )
                                  (list (+ (car pTarget1) (* idx arrayDist)) 
                                        (cadr pTarget1)
                                        (caddr pTarget1)
                                  )
                                )
               )
               (ez:ErectOneTwinBridge mEnts pBaseCur pTargetCur tiltAng bridgeWid 
                                      skipTie
               )
               (setq erectedCnt (1+ erectedCnt)
                     idx        (1+ idx)
               )
             )
           )
         )
        )

        ((= placeMode "PickEach")
         (setq idx 1)
         (foreach item modelItems 
           (setq mEnts      (car item)
                 pBaseCur   (cadr item)
                 pTargetCur (getpoint pBaseCur 
                                      (strcat "\n>>> Klik Titik Tumpuan Kiri-Depan (Y-Min) pada Lantai 3D EZDG #" 
                                              (itoa idx)
                                              ": "
                                      )
                            )
           )
           (if pTargetCur 
             (progn 
               (ez:ErectOneTwinBridge 
                 mEnts
                 pBaseCur
                 (ez:Ensure3D pTargetCur)
                 tiltAng
                 bridgeWid
                 skipTie
               )
               (setq erectedCnt (1+ erectedCnt))
             )
           )
           (setq idx (1+ idx))
         )
        )
      )

      (if (> erectedCnt 0) 
        (ez:Log 
          (strcat "SUKSES! " 
                  (itoa erectedCnt)
                  " Pasang Rangka Pelengkung 3D berhasil diberdirikan ke atas Lantai EZDG!"
          )
          "S"
        )
        (ez:Log "Penempatan 3D dibatalkan." "I")
      )
    )
    (ez:Log "Batal: Tidak ada objek rangka 2D yang dipilih." "E")
  )
)

;; --- 8.6: 3D CHAIN EXTRACTION & INTERPOLATION HELPERS ---

(defun ez:MidPt3D (p1 p2) 
  (list (* 0.5 (+ (car p1) (car p2))) 
        (* 0.5 (+ (cadr p1) (cadr p2)))
        (* 0.5 (+ (caddr p1) (caddr p2)))
  )
)

(defun ez:InterpPt3D (p1 p2 frac) 
  (list (+ (car p1) (* frac (- (car p2) (car p1)))) 
        (+ (cadr p1) (* frac (- (cadr p2) (cadr p1))))
        (+ (caddr p1) (* frac (- (caddr p2) (caddr p1))))
  )
)

(defun ez:DedupeSort3DPts (pts tol / sorted res) 
  (setq sorted (vl-sort pts '(lambda (a b) (< (car a) (car b))))
        res    nil
  )
  (foreach p sorted 
    (if (or (not res) (> (distance p (car res)) tol)) 
      (setq res (cons p res))
    )
  )
  (reverse res)
)

(defun ez:Extract3DNodesFromSS (ss denseCurve / i ent ed typ rawPts par endPar 
                                totalLen step k pt pA pB pMid
                               ) 
  (setq rawPts nil
        i      0
  )
  (while (< i (sslength ss)) 
    (setq ent (ssname ss i)
          ed  (entget ent)
          typ (cdr (assoc 0 ed))
    )
    (cond 
      ((= typ "LINE")
       (setq rawPts (cons (ez:Ensure3D (cdr (assoc 10 ed))) rawPts)
             rawPts (cons (ez:Ensure3D (cdr (assoc 11 ed))) rawPts)
       )
      )
      ((wcmatch typ "LWPOLYLINE,POLYLINE")
       (setq par    (fix (vlax-curve-getStartParam ent))
             endPar (fix (vlax-curve-getEndParam ent))
       )
       (while (<= par endPar) 
         (setq pt (vlax-curve-getPointAtParam ent (float par)))
         (if pt (setq rawPts (cons (ez:Ensure3D pt) rawPts)))
         (if (and denseCurve (< par endPar)) 
           (progn 
             (setq pA   (vlax-curve-getPointAtParam ent (float par))
                   pB   (vlax-curve-getPointAtParam ent (float (1+ par)))
                   pMid (vlax-curve-getPointAtParam ent (+ par 0.5))
             )
             (if (and pA pB pMid (> (distance pMid (ez:MidPt3D pA pB)) 1e-2)) 
               (progn 
                 (setq k 1)
                 (while (< k 20) 
                   (setq pt (vlax-curve-getPointAtParam ent 
                                                        (+ par (/ (float k) 20.0))
                            )
                   )
                   (if pt (setq rawPts (cons (ez:Ensure3D pt) rawPts)))
                   (setq k (1+ k))
                 )
               )
             )
           )
         )
         (setq par (1+ par))
       )
      )
      ((wcmatch typ "ARC,SPLINE,ELLIPSE")
       (setq totalLen (vlax-curve-getDistAtParam ent (vlax-curve-getEndParam ent))
             step     (/ totalLen 100.0)
             k        0
       )
       (while (<= k 100) 
         (setq pt (vlax-curve-getPointAtDist ent 
                                             (if (= k 100) totalLen (* k step))
                  )
         )
         (if pt (setq rawPts (cons (ez:Ensure3D pt) rawPts)))
         (setq k (1+ k))
       )
      )
    )
    (setq i (1+ i))
  )
  (ez:DedupeSort3DPts rawPts 1e-2)
)

(defun ez:Eval3DChainAtX (chainPts xTarget / rest p1 p2 x1 x2 frac res) 
  (cond 
    ((<= xTarget (+ (caar chainPts) 1e-4)) (car chainPts))
    ((>= xTarget (- (car (last chainPts)) 1e-4)) (last chainPts))
    (T
     (setq rest chainPts
           res  nil
     )
     (while (and (cdr rest) (not res)) 
       (setq p1 (car rest)
             p2 (cadr rest)
             x1 (car p1)
             x2 (car p2)
       )
       (if (and (<= x1 (+ xTarget 1e-4)) (>= x2 (- xTarget 1e-4))) 
         (if (<= (abs (- x2 x1)) 1e-6) 
           (setq res p1)
           (setq frac (/ (- xTarget x1) (- x2 x1))
                 res  (ez:InterpPt3D p1 p2 frac)
           )
         )
       )
       (setq rest (cdr rest))
     )
     (if res res (last chainPts))
    )
  )
)

(defun ez:BuildMatched3DChains (ss1 ss2 nodeMode secDist nSeg / dense c1 c2 xStart 
                                xEnd spanX xList xCur i pts1 pts2
                               ) 
  (setq dense (if (= nodeMode "ExistingNodes") nil T)
        c1    (ez:Extract3DNodesFromSS ss1 dense)
        c2    (ez:Extract3DNodesFromSS ss2 dense)
  )
  (if (and (>= (length c1) 2) (>= (length c2) 2)) 
    (cond 
      ((= nodeMode "ExistingNodes")
       (if (= (length c1) (length c2)) 
         (list c1 c2)
         (progn 
           (setq c2   (ez:Extract3DNodesFromSS ss2 T)
                 pts2 (mapcar '(lambda (p) (ez:Eval3DChainAtX c2 (car p))) c1)
           )
           (list c1 pts2)
         )
       )
      )
      ((= nodeMode "SectionDist")
       (setq xStart (max (car (car c1)) (car (car c2)))
             xEnd   (min (car (last c1)) (car (last c2)))
             xList  (list xStart)
             xCur   (+ xStart secDist)
       )
       (while (< xCur (- xEnd 1e-3)) 
         (setq xList (cons xCur xList)
               xCur  (+ xCur secDist)
         )
       )
       (setq xList (reverse (cons xEnd xList))
             pts1  (mapcar '(lambda (x) (ez:Eval3DChainAtX c1 x)) xList)
             pts2  (mapcar '(lambda (x) (ez:Eval3DChainAtX c2 x)) xList)
       )
       (list pts1 pts2)
      )
      (T
       (setq xStart (max (car (car c1)) (car (car c2)))
             xEnd   (min (car (last c1)) (car (last c2)))
             spanX  (- xEnd xStart)
             xList  nil
             i      0
       )
       (while (<= i nSeg) 
         (setq xList (cons (+ xStart (* (/ (float i) (float nSeg)) spanX)) xList)
               i     (1+ i)
         )
       )
       (setq xList (reverse xList)
             pts1  (mapcar '(lambda (x) (ez:Eval3DChainAtX c1 x)) xList)
             pts2  (mapcar '(lambda (x) (ez:Eval3DChainAtX c2 x)) xList)
       )
       (list pts1 pts2)
      )
    )
    nil
  )
)

;; ==============================================================================
;; [ SECTION 8.7: EZB3D v3.9 — MULTI-BRIDGE 3D TOP LATERAL BRACING ENGINE ]
;; ==============================================================================

(defun ez:GenerateOneTopBracing3D (ss1 ss2 braceType kDir nodeMode secDist nSeg 
                                   clearMode skipEnd minClearZ incStruts splitMid 
                                   modelIdx / chains pts1 pts2 totalSeg zBase curLay 
                                   cnt validPanels i startIdx endIdx midIdx idx a1 a2 
                                   b1 b2 m1 m2 cPt pMidA pMidB
                                  ) 
  (ez:EnsureBridgeLayers)
  (setq chains (ez:BuildMatched3DChains ss1 ss2 nodeMode secDist nSeg))
  (if chains 
    (progn 
      (setq pts1     (car chains)
            pts2     (cadr chains)
            totalSeg (1- (length pts1))
            zBase    (min (caddr (car pts1)) (caddr (last pts1)))
            curLay   "Bracing Atas"
            cnt      0
      )

      (setq validPanels nil
            i           0
      )
      (while (<= i totalSeg) 
        (cond 
          ((= clearMode "Full")
           (setq validPanels (cons i validPanels))
          )
          ((= clearMode "SkipPanels")
           (if (and (>= i skipEnd) (<= i (- totalSeg skipEnd))) 
             (setq validPanels (cons i validPanels))
           )
          )
          ((= clearMode "MinHeight")
           (if (>= (- (caddr (nth i pts1)) zBase) minClearZ) 
             (setq validPanels (cons i validPanels))
           )
          )
        )
        (setq i (1+ i))
      )
      (setq validPanels (reverse validPanels))

      (if (>= (length validPanels) 1) 
        (progn 
          (setq startIdx (car validPanels)
                endIdx   (last validPanels)
                midIdx   (/ (+ startIdx endIdx) 2.0)
          )

          (if (= incStruts "Yes") 
            (foreach idx validPanels 
              (setq a1 (nth idx pts1)
                    b1 (nth idx pts2)
                    m1 (ez:MidPt3D a1 b1)
              )
              (if 
                (and (or (= braceType "KTruss") (= braceType "Diamond")) 
                     (= splitMid "Split")
                )
                (progn 
                  (if (ez:MakeLine a1 m1 curLay nil) (setq cnt (1+ cnt)))
                  (if (ez:MakeLine m1 b1 curLay nil) (setq cnt (1+ cnt)))
                )
                (if (ez:MakeLine a1 b1 curLay nil) (setq cnt (1+ cnt)))
              )
            )
          )

          (setq i startIdx)
          (while (< i endIdx) 
            (setq a1 (nth i pts1)
                  a2 (nth (1+ i) pts1)
                  b1 (nth i pts2)
                  b2 (nth (1+ i) pts2)
                  m1 (ez:MidPt3D a1 b1)
                  m2 (ez:MidPt3D a2 b2)
            )
            (cond 
              ((= braceType "KTruss")
               (if 
                 (or (= kDir "Forward") 
                     (and (= kDir "Symmetric") (< i midIdx))
                 )
                 (progn 
                   (if (ez:MakeLine a1 m2 curLay nil) (setq cnt (1+ cnt)))
                   (if (ez:MakeLine b1 m2 curLay nil) (setq cnt (1+ cnt)))
                 )
                 (progn 
                   (if (ez:MakeLine a2 m1 curLay nil) (setq cnt (1+ cnt)))
                   (if (ez:MakeLine b2 m1 curLay nil) (setq cnt (1+ cnt)))
                 )
               )
              )
              ((= braceType "XBrace")
               (if (= splitMid "Split") 
                 (progn 
                   (setq cPt (ez:MidPt3D m1 m2))
                   (if (ez:MakeLine a1 cPt curLay nil) (setq cnt (1+ cnt)))
                   (if (ez:MakeLine cPt b2 curLay nil) (setq cnt (1+ cnt)))
                   (if (ez:MakeLine b1 cPt curLay nil) (setq cnt (1+ cnt)))
                   (if (ez:MakeLine cPt a2 curLay nil) (setq cnt (1+ cnt)))
                 )
                 (progn 
                   (if (ez:MakeLine a1 b2 curLay nil) (setq cnt (1+ cnt)))
                   (if (ez:MakeLine b1 a2 curLay nil) (setq cnt (1+ cnt)))
                 )
               )
              )
              ((= braceType "Warren")
               (if (= (rem i 2) 0) 
                 (if (ez:MakeLine a1 b2 curLay nil) (setq cnt (1+ cnt)))
                 (if (ez:MakeLine b1 a2 curLay nil) (setq cnt (1+ cnt)))
               )
              )
              ((= braceType "Diamond")
               (setq pMidA (ez:MidPt3D a1 a2)
                     pMidB (ez:MidPt3D b1 b2)
               )
               (if (ez:MakeLine m1 pMidA curLay nil) (setq cnt (1+ cnt)))
               (if (ez:MakeLine m1 pMidB curLay nil) (setq cnt (1+ cnt)))
               (if (ez:MakeLine pMidA m2 curLay nil) (setq cnt (1+ cnt)))
               (if (ez:MakeLine pMidB m2 curLay nil) (setq cnt (1+ cnt)))
              )
            )
            (setq i (1+ i))
          )

          (ez:Log 
            (strcat "Model #" 
                    (itoa modelIdx)
                    " ("
                    braceType
                    ") selesai! "
                    (itoa cnt)
                    " batang pada layer 'Bracing Atas' dibuat."
            )
            "S"
          )
          cnt
        )
        (progn 
          (ez:Log 
            (strcat "Model #" 
                    (itoa modelIdx)
                    ": Tidak ada panel yang memenuhi syarat ruang bebas (Portal Clearance)!"
            )
            "E"
          )
          0
        )
      )
    )
    (progn 
      (ez:Log 
        (strcat "Model #" 
                (itoa modelIdx)
                ": Gagal membaca titik buhul 3D dari pelengkung yang dipilih."
        )
        "E"
      )
      0
    )
  )
)

(defun ez:RunTopBracing3D (ezDoc / ss1 ss2 braceType kDir nodeMode secDist nSeg 
                           clearMode skipEnd minClearZ incStruts splitMid modelIdx 
                           totalModels totalElems loopMore cCnt
                          ) 
  (ez:Log "MULTI-BRIDGE 3D TOP LATERAL BRACING ENGINE (EZB3D v3.9)" "H")
  (princ "\n=========================================================================")
  (princ "\n  PANDUAN SINGKAT EZB3D (IKATAN ANGIN ATAS PELENGKUNG 3D):")
  (princ "\n  1. Pilih Busur Pelengkung Kiri (1) lalu Pelengkung Kanan (2) pada MODEL #1.")
  (princ "\n     (Catatan: Hanya blok garis/busur TOP CHORD pelengkung, jangan blok hanger/lantai!)")
  (princ "\n  2. Seluruh batang otomatis masuk ke layer 'Bracing Atas' (Warna 130).")
  (princ "\n=========================================================================")

  (princ "\n\n>>> (MODEL #1) Langkah 1a: Blok Busur Pelengkung KIRI (Hanya Top Chord): ")
  (setq ss1 (ssget '((0 . "LINE,LWPOLYLINE,POLYLINE,ARC,SPLINE"))))
  (if ss1 
    (progn 
      (princ "\n>>> (MODEL #1) Langkah 1b: Blok Busur Pelengkung KANAN (Hanya Top Chord): ")
      (setq ss2 (ssget '((0 . "LINE,LWPOLYLINE,POLYLINE,ARC,SPLINE"))))
    )
  )

  (if (and ss1 ss2) 
    (progn 
      (initget "KTruss XBrace StrutOnly Warren Diamond")
      (setq braceType (getkword 
                        (strcat "\n 3.) Pilih Pola Ikatan Angin Atas [KTruss/XBrace/StrutOnly/Warren/Diamond] <" 
                                *ez-mem:brace3dType*
                                ">: "
                        )
                      )
      )
      (if braceType 
        (setq *ez-mem:brace3dType* braceType)
        (setq braceType *ez-mem:brace3dType*)
      )

      (setq kDir "Symmetric")
      (if (= braceType "KTruss") 
        (progn 
          (initget "Symmetric Forward Backward")
          (setq kDir (getkword "\n    Arah Puncak K-Truss [Symmetric/Forward/Backward] <Symmetric>: "))
          (if (not kDir) (setq kDir "Symmetric"))
        )
      )

      (initget "ExistingNodes SectionDist PanelCount")
      (setq nodeMode (getkword 
                       (strcat "\n 4.) Penentuan Titik Buhul Bracing [ExistingNodes/SectionDist/PanelCount] <" 
                               *ez-mem:nodeMode3d*
                               ">: "
                       )
                     )
      )
      (if nodeMode 
        (setq *ez-mem:nodeMode3d* nodeMode)
        (setq nodeMode *ez-mem:nodeMode3d*)
      )

      (setq secDist *ez-mem:secDist*
            nSeg    *ez-mem:segCount*
      )
      (cond 
        ((= nodeMode "SectionDist")
         (setq secDist (ez:GetDistDefault "\n    Masukkan Jarak Horizontal per Panel Bracing" '*ez-mem:secDist* 0.0))
        )
        ((= nodeMode "PanelCount")
         (setq nSeg (ez:GetIntDefault "\n    Masukkan Jumlah Total Panel Sepanjang Bentang" '*ez-mem:segCount* 1))
        )
      )

      (initget "SkipPanels MinHeight Full")
      (setq clearMode (getkword "\n 5.) Batas Portal Clearance [SkipPanels/MinHeight/Full] <SkipPanels>: "))
      (if (not clearMode) (setq clearMode "SkipPanels"))

      (setq skipEnd   *ez-mem:skipEnd*
            minClearZ *ez-mem:minClearZ*
      )
      (cond 
        ((= clearMode "SkipPanels")
         (setq skipEnd (ez:GetIntDefault "\n    Kosongkan berapa panel dari ujung tumpuan Kiri & Kanan?" '*ez-mem:skipEnd* -1))
        )
        ((= clearMode "MinHeight")
         (setq minClearZ (ez:GetDistDefault "\n    Masukkan Tinggi Ruang Bebas Minimum (Z dari tumpuan)" '*ez-mem:minClearZ* -1.0))
        )
      )

      (if (/= braceType "StrutOnly") 
        (progn 
          (initget "Yes No")
          (setq incStruts (getkword "\n 6.) Gambar juga Batang Melintang Lurus (Transverse Strut)? [Yes/No] <Yes>: "))
          (if (not incStruts) (setq incStruts "Yes"))

          (initget "Split Continuous")
          (setq splitMid (getkword "\n 7.) Mode Pertemuan Batang [Split/Continuous] <Split>: "))
          (if (not splitMid) (setq splitMid "Split"))
        )
        (setq incStruts "Yes"
              splitMid  "Continuous"
        )
      )

      (setq totalModels 0
            totalElems  0
            modelIdx    1
      )
      (setq cCnt (ez:GenerateOneTopBracing3D ss1 ss2 braceType kDir nodeMode secDist 
                                             nSeg clearMode skipEnd minClearZ incStruts splitMid modelIdx
                 )
      )
      (if (> cCnt 0) 
        (setq totalModels (1+ totalModels)
              totalElems  (+ totalElems cCnt)
        )
      )

      (princ "\n=========================================================================")
      (princ 
        (strcat "\n (MODE RAPID LOOP AKTIF) Setelan (" braceType " | " nodeMode " | " 
                clearMode ") dikunci otomatis!"
        )
      )
      (princ "\n Langsung pilih Pelengkung Kiri & Kanan untuk Jembatan berikutnya.")
      (princ "\n Tekan (ENTER / SPASI) pada ruang kosong jika sudah selesai semua.")
      (princ "\n=========================================================================")

      (setq loopMore T
            modelIdx 2
      )
      (while loopMore 
        (princ 
          (strcat "\n\n>>> (MODEL #" 
                  (itoa modelIdx)
                  ") Blok Pelengkung KIRI (atau tekan ENTER jika selesai): "
          )
        )
        (setq ss1 (ssget '((0 . "LINE,LWPOLYLINE,POLYLINE,ARC,SPLINE"))))
        (if ss1 
          (progn 
            (princ 
              (strcat "\n>>> (MODEL #" 
                      (itoa modelIdx)
                      ") Blok Pelengkung KANAN: "
              )
            )
            (setq ss2 (ssget '((0 . "LINE,LWPOLYLINE,POLYLINE,ARC,SPLINE"))))
            (if ss2 
              (progn 
                (setq cCnt (ez:GenerateOneTopBracing3D ss1 ss2 braceType kDir 
                                                       nodeMode secDist nSeg clearMode skipEnd minClearZ 
                                                       incStruts splitMid modelIdx
                           )
                )
                (if (> cCnt 0) 
                  (setq totalModels (1+ totalModels)
                        totalElems  (+ totalElems cCnt)
                  )
                )
                (setq modelIdx (1+ modelIdx))
              )
              (ez:Log "Pelengkung kanan tidak dipilih, melewati model ini." "I")
            )
          )
          (setq loopMore nil)
        )
      )

      (princ "\n=========================================================================")
      (ez:Log 
        (strcat "SESI EZB3D SELESAI! Total " 
                (itoa totalModels)
                " Jembatan ("
                (itoa totalElems)
                " batang bracing 3D) berhasil dibuat!"
        )
        "S"
      )
      (princ "\n=========================================================================\n")
    )
    (ez:Log 
      "Batal: Kedua pelengkung (Kiri & Kanan) pada Model #1 harus dipilih!"
      "E"
    )
  )
)

;; ==============================================================================
;; [ SECTION 8.8: EZDG v3.9.1 — STANDALONE & TIE-BEAM 3D DECK + 3DFACE ENGINE ]
;; ==============================================================================

(or *ez-mem:bridgeSpan* (setq *ez-mem:bridgeSpan* 60000.0))
(or *ez-mem:pelatElev* (setq *ez-mem:pelatElev* 0.0))

;; --- Pastikan Fungsi Helper Dasar & Layer Selalu Tersedia ---
(defun ez:ShiftPt (pt dx dy dz) 
  (list (+ (car pt) dx) 
        (+ (cadr pt) dy)
        (+ (if (caddr pt) (caddr pt) 0.0) dz)
  )
)

(defun ez:Make3DFace (p1 p2 p3 p4 layer color / lst) 
  (if (and p1 p2 p3 p4) 
    (progn 
      (setq lst (list '(0 . "3DFACE") 
                      '(100 . "AcDbEntity")
                      '(100 . "AcDbFace")
                      (cons 10 (ez:Ensure3D p1))
                      (cons 11 (ez:Ensure3D p2))
                      (cons 12 (ez:Ensure3D p3))
                      (cons 13 (ez:Ensure3D p4))
                      '(70 . 0)
                )
      )
      (if layer (setq lst (append lst (list (cons 8 layer)))))
      (if color (setq lst (append lst (list (cons 62 color)))))
      (entmakex lst)
    )
  )
)

(defun ez:EnsureLayer (layName aciColor) 
  (if (not (tblsearch "LAYER" layName)) 
    (entmakex 
      (list '(0 . "LAYER") 
            '(100 . "AcDbSymbolTableRecord")
            '(100 . "AcDbLayerTableRecord")
            (cons 2 layName)
            '(70 . 0)
            (cons 62 (if aciColor aciColor 7))
            '(6 . "Continuous")
      )
    )
  )
  layName
)

(defun ez:EnsureBridgeLayers () 
  (ez:EnsureLayer "Bracing Atas" 130)
  (ez:EnsureLayer "Bracing Bawah" 130)
  (ez:EnsureLayer "Cable" 70)
  (ez:EnsureLayer "Cross Girder" 170)
  (ez:EnsureLayer "LINK" 90)
  (ez:EnsureLayer "Pelat" 10)
  (ez:EnsureLayer "Perkerasan" 100)
  (ez:EnsureLayer "Rangka Utama" 30)
  (ez:EnsureLayer "Stringer" 210)
  (ez:EnsureLayer "Trotoar" 40)
)

(defun ez:GetPerkerasanFactors (wPerk unitScale / wPerkMM maxBays k factors) 
  (setq wPerkMM (fix (+ (* (/ wPerk unitScale) 1000.0) 0.5))
        maxBays (max 1 (fix (/ wPerkMM 1000)))
        factors nil
        k       1
  )
  (while (<= k maxBays) 
    (if (= (rem wPerkMM k) 0) 
      (setq factors (cons k factors))
    )
    (setq k (1+ k))
  )
  (if (not factors) 
    (progn 
      (setq k 1)
      (while (<= k maxBays) 
        (setq factors (cons k factors)
              k       (1+ k)
        )
      )
    )
  )
  (reverse factors)
)

(defun ez:BuildDeckSectionFracs (wTotal tieOffset wTrot strDiv / yPerk1 yPerk2 dyPerk 
                                 k cgYList strYList
                                ) 
  (setq yPerk1   (+ tieOffset wTrot)
        yPerk2   (- wTotal tieOffset wTrot)
        dyPerk   (/ (max 0.0 (- yPerk2 yPerk1)) (float (max 1 strDiv)))
        cgYList  (list 0.0)
        strYList nil
  )
  (if (> tieOffset 1e-4) 
    (setq cgYList (cons tieOffset cgYList))
  )
  (if (> (+ tieOffset wTrot) 1e-4) 
    (progn 
      (setq cgYList  (cons yPerk1 cgYList)
            strYList (cons yPerk1 strYList)
      )
    )
  )
  (setq k 1)
  (while (< k strDiv) 
    (setq cgYList  (cons (+ yPerk1 (* k dyPerk)) cgYList)
          strYList (cons (+ yPerk1 (* k dyPerk)) strYList)
          k        (1+ k)
    )
  )
  (if (> (+ tieOffset wTrot) 1e-4) 
    (progn 
      (setq cgYList  (cons yPerk2 cgYList)
            strYList (cons yPerk2 strYList)
      )
    )
  )
  (if (> tieOffset 1e-4) 
    (setq cgYList (cons (- wTotal tieOffset) cgYList))
  )
  (setq cgYList  (reverse (cons wTotal cgYList))
        strYList (reverse strYList)
  )
  (list 
    (mapcar '(lambda (y) (/ y wTotal)) cgYList)
    (mapcar '(lambda (y) (/ y wTotal)) strYList)
  )
)

(defun ez:DrawDeck3DFacePanel (a1 a2 b1 b2 fTrot1Out fTrot1In fTrot2In fTrot2Out 
                               wTrot pelatElev trotElev / p1 p2 p3 p4 q1 q2 q3 q4 cnt
                              ) 
  (setq cnt 0)

  ;; 1. ZONA KIRI: Pelat Kiri & Trotoar Kiri (per segmen panel)
  (if (> wTrot 1e-4) 
    (progn 
      (setq p1 (ez:ShiftPt (ez:InterpPt3D a1 b1 fTrot1Out) 0.0 0.0 pelatElev)
            p2 (ez:ShiftPt (ez:InterpPt3D a2 b2 fTrot1Out) 0.0 0.0 pelatElev)
            p3 (ez:ShiftPt (ez:InterpPt3D a2 b2 fTrot1In) 0.0 0.0 pelatElev)
            p4 (ez:ShiftPt (ez:InterpPt3D a1 b1 fTrot1In) 0.0 0.0 pelatElev)
      )
      (if (ez:Make3DFace p1 p2 p3 p4 "Pelat" nil) 
        (setq cnt (1+ cnt))
      )
      (setq q1 (ez:ShiftPt p1 0.0 0.0 trotElev)
            q2 (ez:ShiftPt p2 0.0 0.0 trotElev)
            q3 (ez:ShiftPt p3 0.0 0.0 trotElev)
            q4 (ez:ShiftPt p4 0.0 0.0 trotElev)
      )
      (if (ez:Make3DFace q1 q2 q3 q4 "Trotoar" nil) 
        (setq cnt (1+ cnt))
      )
    )
  )

  ;; 2. ZONA TENGAH: Perkerasan (Utuh dari Pelat Kiri ke Pelat Kanan, bersegmen per panel X)
  (setq p1 (ez:ShiftPt (ez:InterpPt3D a1 b1 fTrot1In) 0.0 0.0 pelatElev)
        p2 (ez:ShiftPt (ez:InterpPt3D a2 b2 fTrot1In) 0.0 0.0 pelatElev)
        p3 (ez:ShiftPt (ez:InterpPt3D a2 b2 fTrot2In) 0.0 0.0 pelatElev)
        p4 (ez:ShiftPt (ez:InterpPt3D a1 b1 fTrot2In) 0.0 0.0 pelatElev)
  )
  (if (ez:Make3DFace p1 p2 p3 p4 "Perkerasan" nil) 
    (setq cnt (1+ cnt))
  )

  ;; 3. ZONA KANAN: Pelat Kanan & Trotoar Kanan (per segmen panel)
  (if (> wTrot 1e-4) 
    (progn 
      (setq p1 (ez:ShiftPt (ez:InterpPt3D a1 b1 fTrot2In) 0.0 0.0 pelatElev)
            p2 (ez:ShiftPt (ez:InterpPt3D a2 b2 fTrot2In) 0.0 0.0 pelatElev)
            p3 (ez:ShiftPt (ez:InterpPt3D a2 b2 fTrot2Out) 0.0 0.0 pelatElev)
            p4 (ez:ShiftPt (ez:InterpPt3D a1 b1 fTrot2Out) 0.0 0.0 pelatElev)
      )
      (if (ez:Make3DFace p1 p2 p3 p4 "Pelat" nil) 
        (setq cnt (1+ cnt))
      )
      (setq q1 (ez:ShiftPt p1 0.0 0.0 trotElev)
            q2 (ez:ShiftPt p2 0.0 0.0 trotElev)
            q3 (ez:ShiftPt p3 0.0 0.0 trotElev)
            q4 (ez:ShiftPt p4 0.0 0.0 trotElev)
      )
      (if (ez:Make3DFace q1 q2 q3 q4 "Trotoar" nil) 
        (setq cnt (1+ cnt))
      )
    )
  )
  cnt
)

(defun ez:BuildDeckFromChains (pts1 pts2 drawTieBeams tieOffset wTrot strDiv botBrace 
                               makeFaces pelatElev trotElev modelIdx / totalSeg wTotal 
                               fracPair cgFracs strFracs fTrot1Out fTrot1In fTrot2In 
                               fTrot2Out i j f1 f2 a1 a2 b1 b2 p1 p2 cPt cntTie cntCG 
                               cntStr cntBr cntFace
                              ) 
  (ez:EnsureBridgeLayers)
  (setq totalSeg  (1- (length pts1))
        wTotal    (max 1e-3 (abs (- (cadar pts2) (cadar pts1))))
        fracPair  (ez:BuildDeckSectionFracs wTotal tieOffset wTrot strDiv)
        cgFracs   (car fracPair)
        strFracs  (cadr fracPair)
        fTrot1Out (/ tieOffset wTotal)
        fTrot1In  (/ (+ tieOffset wTrot) wTotal)
        fTrot2In  (/ (- wTotal tieOffset wTrot) wTotal)
        fTrot2Out (/ (- wTotal tieOffset) wTotal)
        cntTie    0
        cntCG     0
        cntStr    0
        cntBr     0
        cntFace   0
  )

  ;; 1. Gambar Cross-Girders (Layer: "Cross Girder")
  (setq i 0)
  (while (<= i totalSeg) 
    (setq a1 (nth i pts1)
          b1 (nth i pts2)
          j  0
    )
    (while (< j (1- (length cgFracs))) 
      (setq f1 (nth j cgFracs)
            f2 (nth (1+ j) cgFracs)
            p1 (ez:InterpPt3D a1 b1 f1)
            p2 (ez:InterpPt3D a1 b1 f2)
      )
      (if (ez:MakeLine p1 p2 "Cross Girder" nil) 
        (setq cntCG (1+ cntCG))
      )
      (setq j (1+ j))
    )
    (setq i (1+ i))
  )

  ;; 2. Gambar Tie-Beams ("Rangka Utama"), Stringers ("Stringer"), Bracing Bawah, & 3DFACE per Panel
  (setq i 0)
  (while (< i totalSeg) 
    (setq a1 (nth i pts1)
          a2 (nth (1+ i) pts1)
          b1 (nth i pts2)
          b2 (nth (1+ i) pts2)
    )

    ;; 2A. Gambar Tie-Beam Kiri & Kanan Bersegmen pada Layer "Rangka Utama"
    (if drawTieBeams 
      (progn 
        (if (ez:MakeLine a1 a2 "Rangka Utama" nil) (setq cntTie (1+ cntTie)))
        (if (ez:MakeLine b1 b2 "Rangka Utama" nil) (setq cntTie (1+ cntTie)))
      )
    )

    ;; 2B. Longitudinal Stringers pada Area Perkerasan (Layer: "Stringer")
    (foreach fS strFracs 
      (setq p1 (ez:InterpPt3D a1 b1 fS)
            p2 (ez:InterpPt3D a2 b2 fS)
      )
      (if (ez:MakeLine p1 p2 "Stringer" nil) 
        (setq cntStr (1+ cntStr))
      )
    )

    ;; 2C. Bottom Wind Bracing (Layer: "Bracing Bawah")
    (cond 
      ((= botBrace "XBrace")
       (setq cPt (ez:MidPt3D (ez:MidPt3D a1 b1) (ez:MidPt3D a2 b2)))
       (if (ez:MakeLine a1 cPt "Bracing Bawah" nil) (setq cntBr (1+ cntBr)))
       (if (ez:MakeLine cPt b2 "Bracing Bawah" nil) (setq cntBr (1+ cntBr)))
       (if (ez:MakeLine b1 cPt "Bracing Bawah" nil) (setq cntBr (1+ cntBr)))
       (if (ez:MakeLine cPt a2 "Bracing Bawah" nil) (setq cntBr (1+ cntBr)))
      )
      ((= botBrace "KBrace")
       (setq cPt (ez:MidPt3D a2 b2))
       (if (ez:MakeLine a1 cPt "Bracing Bawah" nil) (setq cntBr (1+ cntBr)))
       (if (ez:MakeLine b1 cPt "Bracing Bawah" nil) (setq cntBr (1+ cntBr)))
      )
    )

    ;; 2D. Gambar 3DFACE (Pelat, Perkerasan utuh Pelat-ke-Pelat, & Trotoar) per Segmen Panel
    (if (= makeFaces "Yes") 
      (setq cntFace (+ cntFace 
                       (ez:DrawDeck3DFacePanel a1 a2 b1 b2 fTrot1Out fTrot1In 
                                               fTrot2In fTrot2Out wTrot pelatElev trotElev
                       )
                    )
      )
    )
    (setq i (1+ i))
  )

  (ez:Log 
    (strcat "Lantai Model #" 
            (itoa modelIdx)
            " Selesai! "
            (if (> cntTie 0) (strcat "TieBeam=" (itoa cntTie) " | ") "")
            "CrossGirder="
            (itoa cntCG)
            " | Stringer="
            (itoa cntStr)
            " | BracingBawah="
            (itoa cntBr)
            " | 3DFace="
            (itoa cntFace)
    )
    "S"
  )
  (+ cntTie cntCG cntStr cntBr cntFace)
)

(defun ez:MakeStraightDeckChains (pBase spanL wTotal nodeMode secDist nSeg / x0 y0 z0 
                                  xList xCur i pts1 pts2
                                 ) 
  (setq pBase (ez:Ensure3D pBase)
        x0    (car pBase)
        y0    (cadr pBase)
        z0    (caddr pBase)
        xList nil
  )
  (if (= nodeMode "SectionDist") 
    (progn 
      (setq xList (list x0)
            xCur  (+ x0 secDist)
      )
      (while (< xCur (- (+ x0 spanL) 1e-3)) 
        (setq xList (cons xCur xList)
              xCur  (+ xCur secDist)
        )
      )
      (setq xList (reverse (cons (+ x0 spanL) xList)))
    )
    (progn 
      (setq i 0)
      (while (<= i nSeg) 
        (setq xList (cons (+ x0 (* (/ (float i) (float nSeg)) spanL)) xList)
              i     (1+ i)
        )
      )
      (setq xList (reverse xList))
    )
  )
  (setq pts1 (mapcar '(lambda (x) (list x y0 z0)) xList)
        pts2 (mapcar '(lambda (x) (list x (+ y0 wTotal) z0)) xList)
  )
  (list pts1 pts2)
)

(defun ez:DeleteSS (ss / i e) 
  (if ss 
    (progn 
      (setq i 0)
      (while (< i (sslength ss)) 
        (setq e (ssname ss i))
        (if (and e (entget e)) (entdel e))
        (setq i (1+ i))
      )
    )
  )
)

(defun ez:GenerateOneDeckGrid3D (ss1 ss2 nodeMode secDist nSeg tieOffset wTrot strDiv 
                                 botBrace makeFaces pelatElev trotElev modelIdx / c1 
                                 c2 tmpSS chains res
                                ) 
  (setq c1 (ez:Extract3DNodesFromSS ss1 nil)
        c2 (ez:Extract3DNodesFromSS ss2 nil)
  )
  (if (and c1 c2 (> (cadar c1) (cadar c2))) 
    (setq tmpSS ss1
          ss1   ss2
          ss2   tmpSS
    )
  )
  (setq chains (ez:BuildMatched3DChains ss1 ss2 nodeMode secDist nSeg))
  (if chains 
    (progn 
      ;; Hapus garis Tie-Beam lama (misal masih 1 garis utuh) dan ganti dengan Tie-Beam bersegmen pada layer "Rangka Utama"
      (ez:DeleteSS ss1)
      (ez:DeleteSS ss2)
      (ez:BuildDeckFromChains 
        (car chains)
        (cadr chains)
        T
        tieOffset
        wTrot
        strDiv
        botBrace
        makeFaces
        pelatElev
        trotElev
        modelIdx
      )
    )
    0
  )
)

(defun ez:RunDeckGrid3D (ezDoc / deckMode pBase spanIn wInit ss1 ss2 c1 c2 unitScale 
                         nodeMode secDist nSeg tieOffset wRemain wTrot wPerk factors 
                         kwStr defDiv strChoice strDiv botBrace makeFaces defElev 
                         pelatElev trotElev chains totalModels totalElems modelIdx 
                         loopMore cCnt
                        ) 
  (ez:Log 
    "FIRST-STEP 3D DECK BUILDER, STRINGER FACTOR & 3DFACE ENGINE (EZDG v3.9.1)"
    "H"
  )
  (princ "\n=========================================================================")
  (princ "\n  ALUR KERJA BARU (EZDG -> EZAG -> EZH -> EZ3D -> EZB3D):")
  (princ "\n  * Pilih 'BuatBaru' untuk langsung membuat Lantai Jembatan 3D dari kosong")
  (princ "\n    atau 'PilihTieBeam' jika sudah membuat 2 garis tepi lantai.")
  (princ "\n  * Otomatis memecah Tie-Beam sesuai segmen panel pada layer 'Rangka Utama'!")
  (princ "\n=========================================================================")
  (ez:EnsureBridgeLayers)

  (initget "BuatBaru PilihTieBeam")
  (setq deckMode (getkword "\n 1.) Mode Pembuatan Lantai [BuatBaru (Dari Kosong)/PilihTieBeam (Dari Garis Ada)] <BuatBaru>: "))
  (if (not deckMode) (setq deckMode "BuatBaru"))

  (setq wInit nil)
  (if (= deckMode "BuatBaru") 
    (progn 
      (setq pBase (getpoint "\n 2a.) Klik Titik Tumpuan Kiri-Depan Lantai (X0, Y-Min, Z0): "))
      (if pBase 
        (progn 
          (setq spanIn (getdist pBase 
                                (strcat "\n 2b.) Masukkan Panjang Bentang Jembatan L (arah X+) <" 
                                        (rtos *ez-mem:bridgeSpan* 2 2)
                                        ">: "
                                )
                       )
          )
          (if (and spanIn (> spanIn 0.0)) 
            (setq *ez-mem:bridgeSpan* spanIn)
            (setq spanIn *ez-mem:bridgeSpan*)
          )

          (setq wInit (getdist 
                        (strcat "\n 2c.) Masukkan Lebar Total Jembatan W (arah Y+) <" 
                                (rtos *ez-mem:bridgeWid* 2 2)
                                ">: "
                        )
                      )
          )
          (if (and wInit (> wInit 0.0)) 
            (setq *ez-mem:bridgeWid* wInit)
            (setq wInit *ez-mem:bridgeWid*)
          )
        )
      )
    )
    (progn 
      (princ "\n>>> (MODEL #1) 2a.) Blok Garis Tie-Beam Sisi KIRI (Y-Min): ")
      (setq ss1 (ssget '((0 . "LINE,LWPOLYLINE,POLYLINE"))))
      (if ss1 
        (progn 
          (princ "\n>>> (MODEL #1) 2b.) Blok Garis Tie-Beam Sisi KANAN (Y-Max): ")
          (setq ss2 (ssget '((0 . "LINE,LWPOLYLINE,POLYLINE"))))
        )
      )
      (if (and ss1 ss2) 
        (progn 
          (setq c1 (ez:Extract3DNodesFromSS ss1 nil)
                c2 (ez:Extract3DNodesFromSS ss2 nil)
          )
          (if (and (>= (length c1) 2) (>= (length c2) 2)) 
            (setq wInit               (max 1e-3 (abs (- (cadar c2) (cadar c1))))
                  *ez-mem:bridgeWid*  wInit
                  *ez-mem:bridgeSpan* (max 1e-3 
                                           (abs (- (car (last c1)) (caar c1)))
                                      )
            )
          )
        )
      )
    )
  )

  (if (and wInit (> wInit 0.0)) 
    (progn 
      (setq unitScale (if (>= wInit 100.0) 1000.0 1.0))
      (princ 
        (strcat "\n--- Dimensi Jembatan Aktif: Bentang L = " 
                (rtos *ez-mem:bridgeSpan* 2 2)
                " | Lebar Total W = "
                (rtos wInit 2 2)
                (if (>= wInit 100.0) " mm" " m")
                " ---"
        )
      )

      ;; 3. Metode Posisi Cross-Girder Arah Memanjang (Default: PanelCount)
      (if (= deckMode "BuatBaru") 
        (initget "PanelCount SectionDist")
        (initget "PanelCount SectionDist ExistingNodes")
      )
      (setq nodeMode (getkword 
                       (strcat "\n 3.) Metode Posisi Cross-Girder [" 
                               (if (= deckMode "BuatBaru") 
                                 "PanelCount/SectionDist"
                                 "PanelCount/SectionDist/ExistingNodes"
                               )
                               "] <PanelCount>: "
                       )
                     )
      )
      (if (not nodeMode) (setq nodeMode "PanelCount"))

      (setq secDist *ez-mem:secDist*
            nSeg    *ez-mem:segCount*
      )
      (cond 
        ((= nodeMode "SectionDist")
         (setq secDist (getdist 
                         (strcat "\n    Masukkan Jarak Memanjang Antar Cross-Girder <" 
                                 (rtos *ez-mem:secDist* 2 2)
                                 ">: "
                         )
                       )
         )
         (if (and secDist (> secDist 0.0)) 
           (setq *ez-mem:secDist* secDist)
           (setq secDist *ez-mem:secDist*)
         )
         (setq nSeg              (max 1 
                                      (fix (+ (/ *ez-mem:bridgeSpan* secDist) 0.5))
                                 )
               *ez-mem:segCount* nSeg
         )
        )
        ((= nodeMode "PanelCount")
         (setq nSeg (getint 
                      (strcat "\n    Masukkan Jumlah Total Segmen Panel Memanjang <" 
                              (itoa *ez-mem:segCount*)
                              ">: "
                      )
                    )
         )
         (if (and nSeg (> nSeg 0)) 
           (setq *ez-mem:segCount* nSeg)
           (setq nSeg *ez-mem:segCount*)
         )
         (setq secDist          (/ *ez-mem:bridgeSpan* (float nSeg))
               *ez-mem:secDist* secDist
         )
        )
      )

      ;; 4. Input Offset ke Dalam dari Tie-Beam (Opsional)
      (setq tieOffset (getdist 
                        (strcat "\n 4.) Masukkan Offset ke Dalam dari Tie-Beam Kiri & Kanan (0 = Tanpa Offset, misal " 
                                (if (>= wInit 100.0) "500" "0.5")
                                ") <"
                                (rtos *ez-mem:tieOffset* 2 2)
                                ">: "
                        )
                      )
      )
      (if (and tieOffset (>= tieOffset 0.0) (< (* 2.0 tieOffset) wInit)) 
        (setq *ez-mem:tieOffset* tieOffset)
        (setq tieOffset *ez-mem:tieOffset*)
      )
      (setq wRemain (- wInit (* 2.0 tieOffset)))

      ;; 5. Input Lebar Trotoar & Hitung Otomatis Lebar Perkerasan
      (if 
        (or (< *ez-mem:trotWidth* (* 0.05 unitScale)) 
            (>= (* 2.0 *ez-mem:trotWidth*) wRemain)
        )
        (setq *ez-mem:trotWidth* (* 1.0 unitScale))
      )
      (setq wTrot (getdist 
                    (strcat "\n 5.) Masukkan Lebar Trotoar Kiri & Kanan (Sisa lebar setelah offset = " 
                            (rtos wRemain 2 2)
                            ") <"
                            (rtos *ez-mem:trotWidth* 2 2)
                            ">: "
                    )
                  )
      )
      (if (and wTrot (>= wTrot 0.0) (< (* 2.0 wTrot) wRemain)) 
        (setq *ez-mem:trotWidth* wTrot)
        (setq wTrot *ez-mem:trotWidth*)
      )

      (setq wPerk (max (* 1.0 unitScale) (- wRemain (* 2.0 wTrot))))
      (princ "\n-------------------------------------------------------------------------")
      (princ 
        (strcat "\n  SUSUNAN MELINTANG LANTAI (TOTAL = " 
                (rtos wInit 2 2)
                "):"
                "\n  * Offset Tie-Beam Kiri & Kanan : @"
                (rtos tieOffset 2 2)
                "\n  * Lebar Trotoar Kiri & Kanan   : @"
                (rtos wTrot 2 2)
                "\n  * Lebar Area Perkerasan Dalam  : "
                (rtos wPerk 2 2)
                " (Otomatis)"
        )
      )
      (princ "\n-------------------------------------------------------------------------")

      ;; 6. Pilihan Faktor Stringer di Area Perkerasan (Jarak Min 1 Meter)
      (setq factors (ez:GetPerkerasanFactors wPerk unitScale)
            kwStr   (apply 'strcat 
                           (mapcar '(lambda (x) (strcat (itoa x) " ")) factors)
                    )
            defDiv  (if (vl-position *ez-mem:strCount* factors) 
                      *ez-mem:strCount*
                      (last factors)
                    )
      )
      (princ "\n  PILIHAN FAKTOR STRINGER PADA AREA PERKERASAN (Jarak Min 1 Meter):")
      (foreach fVal factors 
        (princ 
          (strcat "\n    -> Faktor [" 
                  (itoa fVal)
                  "] : Jarak Stringer @"
                  (rtos (/ wPerk (float fVal)) 2 2)
                  " ("
                  (itoa (1+ fVal))
                  " garis Stringer di area Perkerasan)"
          )
        )
      )
      (initget kwStr)
      (setq strChoice (getkword 
                        (strcat "\n 6.) Pilih Faktor Pembagi Stringer Perkerasan [" 
                                (vl-string-right-trim " " 
                                                      (ez:ReplaceAllSubstr 
                                                        kwStr
                                                        " "
                                                        "/"
                                                      )
                                )
                                "] <"
                                (itoa defDiv)
                                ">: "
                        )
                      )
      )
      (setq strDiv            (if strChoice (atoi strChoice) defDiv)
            *ez-mem:strCount* strDiv
      )

      ;; 7. Pola Ikatan Angin Bawah ("Bracing Bawah")
      (initget "XBrace KBrace None")
      (setq botBrace (getkword "\n 7.) Pilih Pola Ikatan Angin Bawah (Layer 'Bracing Bawah') [XBrace/KBrace/None] <XBrace>: "))
      (if (not botBrace) (setq botBrace "XBrace"))

      ;; 8. Opsi Pembuatan 3DFACE Otomatis (Pelat, Perkerasan, Trotoar) & Elevasi Z
      (initget "Yes No")
      (setq makeFaces (getkword "\n 8.) Buat 3DFACE Otomatis ('Pelat', 'Perkerasan', & 'Trotoar') per Segmen? [Yes/No] <Yes>: "))
      (if (not makeFaces) (setq makeFaces "Yes"))

      (setq pelatElev *ez-mem:pelatElev*
            trotElev  *ez-mem:trotElev*
      )
      (if (= makeFaces "Yes") 
        (progn 
          (setq pelatElev (getreal 
                            (strcat "\n 9.) Masukkan Ketinggian Z 'Pelat' & 'Perkerasan' dari Tie-Beam (0 = Selevel Tie-Beam) <" 
                                    (rtos *ez-mem:pelatElev* 2 2)
                                    ">: "
                            )
                          )
          )
          (if pelatElev 
            (setq *ez-mem:pelatElev* pelatElev)
            (setq pelatElev *ez-mem:pelatElev*)
          )

          (setq defElev (if (>= wInit 100.0) 200.0 0.20))
          (if 
            (or (<= *ez-mem:trotElev* 0.0) 
                (and (>= wInit 100.0) (< *ez-mem:trotElev* 10.0))
                (and (< wInit 100.0) (> *ez-mem:trotElev* 10.0))
            )
            (setq *ez-mem:trotElev* defElev)
          )
          (setq trotElev (getreal 
                           (strcat "\n10.) Masukkan Selisih Tinggi Z 'Trotoar' di Atas Pelat (Default 200mm) <" 
                                   (rtos *ez-mem:trotElev* 2 2)
                                   ">: "
                           )
                         )
          )
          (if trotElev 
            (setq *ez-mem:trotElev* trotElev)
            (setq trotElev *ez-mem:trotElev*)
          )
        )
      )

      ;; --- EKSEKUSI MODEL #1 & RAPID LOOP ---
      (setq totalModels 0
            totalElems  0
            modelIdx    1
      )

      (if (= deckMode "BuatBaru") 
        (progn 
          (setq chains (ez:MakeStraightDeckChains pBase *ez-mem:bridgeSpan* wInit 
                                                  nodeMode secDist nSeg
                       )
                cCnt   (ez:BuildDeckFromChains 
                         (car chains)
                         (cadr chains)
                         T
                         tieOffset
                         wTrot
                         strDiv
                         botBrace
                         makeFaces
                         pelatElev
                         trotElev
                         modelIdx
                       )
          )
          (if (> cCnt 0) 
            (setq totalModels (1+ totalModels)
                  totalElems  (+ totalElems cCnt)
            )
          )

          (princ "\n=========================================================================")
          (princ "\n (MODE RAPID LOOP EZDG AKTIF) Klik titik tumpuan untuk membuat Lantai berikutnya,")
          (princ "\n atau tekan (ENTER / SPASI) jika sudah selesai dan lanjut ke EZAG!")
          (princ "\n=========================================================================")

          (setq loopMore T
                modelIdx 2
          )
          (while loopMore 
            (setq pBase (getpoint 
                          (strcat "\n>>> (MODEL #" 
                                  (itoa modelIdx)
                                  ") Klik Titik Tumpuan Kiri-Depan Lantai berikutnya (atau ENTER selesai): "
                          )
                        )
            )
            (if pBase 
              (progn 
                (setq chains (ez:MakeStraightDeckChains pBase *ez-mem:bridgeSpan* 
                                                        wInit nodeMode secDist nSeg
                             )
                      cCnt   (ez:BuildDeckFromChains 
                               (car chains)
                               (cadr chains)
                               T
                               tieOffset
                               wTrot
                               strDiv
                               botBrace
                               makeFaces
                               pelatElev
                               trotElev
                               modelIdx
                             )
                )
                (if (> cCnt 0) 
                  (setq totalModels (1+ totalModels)
                        totalElems  (+ totalElems cCnt)
                        modelIdx    (1+ modelIdx)
                  )
                )
              )
              (setq loopMore nil)
            )
          )
        )
        (progn 
          (setq cCnt (ez:GenerateOneDeckGrid3D ss1 ss2 nodeMode secDist nSeg 
                                               tieOffset wTrot strDiv botBrace makeFaces pelatElev trotElev 
                                               modelIdx
                     )
          )
          (if (> cCnt 0) 
            (setq totalModels (1+ totalModels)
                  totalElems  (+ totalElems cCnt)
            )
          )

          (setq loopMore T
                modelIdx 2
          )
          (while loopMore 
            (princ 
              (strcat "\n\n>>> (MODEL #" 
                      (itoa modelIdx)
                      ") Blok Tie-Beam KIRI (atau tekan ENTER jika selesai): "
              )
            )
            (setq ss1 (ssget '((0 . "LINE,LWPOLYLINE,POLYLINE"))))
            (if ss1 
              (progn 
                (princ 
                  (strcat "\n>>> (MODEL #" 
                          (itoa modelIdx)
                          ") Blok Tie-Beam KANAN: "
                  )
                )
                (setq ss2 (ssget '((0 . "LINE,LWPOLYLINE,POLYLINE"))))
                (if ss2 
                  (progn 
                    (setq cCnt (ez:GenerateOneDeckGrid3D ss1 ss2 nodeMode secDist 
                                                         nSeg tieOffset wTrot strDiv botBrace makeFaces 
                                                         pelatElev trotElev modelIdx
                               )
                    )
                    (if (> cCnt 0) 
                      (setq totalModels (1+ totalModels)
                            totalElems  (+ totalElems cCnt)
                            modelIdx    (1+ modelIdx)
                      )
                    )
                  )
                )
              )
              (setq loopMore nil)
            )
          )
        )
      )

      (princ "\n=========================================================================")
      (ez:Log 
        (strcat "SESI EZDG v3.9.1 SELESAI! Total " 
                (itoa totalModels)
                " Lantai Jembatan ("
                (itoa totalElems)
                " elemen) berhasil dibuat! Selanjutnya ketik EZAG -> EZH -> EZ3D -> EZB3D."
        )
        "S"
      )
      (princ "\n=========================================================================\n")
    )
    (ez:Log "Batal: Input dimensi lantai tidak lengkap." "E")
  )
)

;; ==============================================================================
;; [ SECTION 8.9: EZSAP v3.9.1 — SMART GRID & FLEXIBLE AUTO-CLUSTER STUDIO ]
;; ==============================================================================

(defun ez:ShowSapHelp () 
  (textscr)
  (princ "\n===============================================================================")
  (princ "\n  PANDUAN EZSAP v3.9.1 — SMART GRID MATRIX & 3DFACE DXF EXPORTER UNTUK SAP2000")
  (princ "\n===============================================================================")
  (princ "\n  (1) EMPAT MODE SELEKSI JEMBATAN:")
  (princ "\n      * Auto-Cluster Grid : Blok sekaligus banyak model jembatan (misal 5 kolom x")
  (princ "\n                            4 baris = 20 jembatan). Script otomatis memisahkan")
  (princ "\n                            tiap jembatan dan mengekspornya ke 20 file DXF!")
  (princ "\n      * Multi-Pick Loop   : Blok jembatan satu per satu secara manual.")
  (princ "\n      * Single Model      : Blok 1 model jembatan saja lalu langsung ekspor.")
  (princ "\n      * Full DWG          : Ekspor seluruh isi ruang gambar aktif ke 1 file DXF.")
  (princ "\n===============================================================================\n")
  (princ)
)

(defun ez:ReplaceAllSubstr (str oldSub newSub / pos lenOld lenNew) 
  (setq lenOld (strlen oldSub)
        lenNew (strlen newSub)
        pos    0
  )
  (if (> lenOld 0) 
    (while (setq pos (vl-string-search oldSub str pos)) 
      (setq str (strcat (substr str 1 pos) 
                        newSub
                        (substr str (+ pos lenOld 1))
                )
            pos (+ pos lenNew)
      )
    )
  )
  str
)

(defun ez:SplitStrByComma (str / pos item lst) 
  (setq lst nil)
  (while (setq pos (vl-string-search "," str)) 
    (setq item (vl-string-trim " \t" (substr str 1 pos))
          str  (substr str (+ pos 2))
    )
    (if (/= item "") (setq lst (cons item lst)))
  )
  (setq item (vl-string-trim " \t" str))
  (if (/= item "") (setq lst (cons item lst)))
  (reverse lst)
)

(defun ez:GetColLabel (colNamesStr colIdx / lst) 
  (setq lst (ez:SplitStrByComma colNamesStr))
  (if (and lst (<= colIdx (length lst)) (> colIdx 0)) 
    (nth (1- colIdx) lst)
    (strcat "Col" (itoa colIdx))
  )
)

(defun ez:NormalizeDirPath (dir / len lastCh) 
  (if (or (not dir) (= (vl-string-trim " \t" dir) "")) 
    (getvar "DWGPREFIX")
    (progn 
      (setq dir    (vl-string-trim " \t" (ez:ReplaceAllSubstr dir "/" "\\"))
            len    (strlen dir)
            lastCh (substr dir len 1)
      )
      (if (/= lastCh "\\") (strcat dir "\\") dir)
    )
  )
)

(defun ez:EnsureDirectory (dirPath / cleanPath) 
  (setq cleanPath (vl-string-right-trim "\\" (ez:NormalizeDirPath dirPath)))
  (if (not (vl-file-directory-p cleanPath)) 
    (vl-catch-all-apply 'vl-mkdir (list cleanPath))
  )
  (vl-file-directory-p cleanPath)
)

(defun ez:BrowseFolderDialog (msg / sh folder folderItem path fallback) 
  (setq path nil)
  (if (setq sh (vl-catch-all-apply 'vlax-create-object (list "Shell.Application"))) 
    (if (not (vl-catch-all-error-p sh)) 
      (progn 
        (setq folder (vl-catch-all-apply 'vlax-invoke 
                                         (list sh 'BrowseForFolder 0 msg 16 "")
                     )
        )
        (if (and folder (not (vl-catch-all-error-p folder))) 
          (progn 
            (setq folderItem (vl-catch-all-apply 'vlax-get-property 
                                                 (list folder 'Self)
                             )
            )
            (if (and folderItem (not (vl-catch-all-error-p folderItem))) 
              (setq path (vl-catch-all-apply 'vlax-get-property 
                                             (list folderItem 'Path)
                         )
              )
            )
          )
        )
        (vl-catch-all-apply 'vlax-release-object (list sh))
      )
    )
  )
  (if (or (not path) (vl-catch-all-error-p path) (= path "")) 
    (progn 
      (setq fallback (getfiled "Pilih Lokasi Folder Tujuan (Klik Save di dalam folder)" 
                               (strcat (ez:NormalizeDirPath *ez-mem:sapOutDir*) 
                                       "PILIH_FOLDER_INI.dxf"
                               )
                               "dxf"
                               1
                     )
      )
      (if fallback 
        (setq path (vl-filename-directory fallback))
      )
    )
  )
  (if (and path (not (vl-catch-all-error-p path)) (/= path "")) 
    (ez:NormalizeDirPath path)
    nil
  )
)

(defun ez:FormatSapFileNameEx (pat seqIdx colIdx rowIdx startVal stepVal resetVal 
                               colNamesStr customTag / dwgBase stepIdx numVal nStr 
                               nnStr valStr colStr rowStr dateStr res k
                              ) 
  (setq dwgBase (vl-filename-base (getvar "DWGNAME"))
        stepIdx (if (= resetVal "1") 
                  (if (= *ez-mem:sapSortOrder* "RowLeftRight") 
                    (1- colIdx)
                    (1- rowIdx)
                  )
                  (1- seqIdx)
                )
        numVal  (+ startVal (* (max 0 stepIdx) stepVal))
        nStr    (itoa seqIdx)
        nnStr   (if (< seqIdx 10) (strcat "0" (itoa seqIdx)) (itoa seqIdx))
        valStr  (itoa numVal)
        colStr  (ez:GetColLabel colNamesStr colIdx)
        rowStr  (itoa rowIdx)
        dateStr (menucmd "M=$(edtime,$(getvar,date),YYYYMODD)")
        res     (if (or (not pat) (= (vl-string-trim " " pat) "")) 
                  "{DWG}_{NN}"
                  pat
                )
  )
  (if (or (not customTag) (= customTag "")) 
    (setq customTag colStr)
  )

  (if (vl-string-search "{" res) 
    (foreach pair (list (list "{DWG}" dwgBase)
                        (list "{dwg}" dwgBase)
                        (list "{COL}" colStr)
                        (list "{col}" colStr)
                        (list "{ROW}" rowStr)
                        (list "{row}" rowStr)
                        (list "{VAL}" valStr)
                        (list "{val}" valStr)
                        (list "{NN}"  nnStr)
                        (list "{nn}"  nnStr)
                        (list "{N}"   nStr)
                        (list "{n}"   nStr)
                        (list "{TAG}" customTag)
                        (list "{tag}" customTag)
                        (list "{DATE}" dateStr)
                        (list "{date}" dateStr)
                  )
      (setq res (ez:ReplaceAllSubstr res (car pair) (cadr pair)))
    )
    (if (> seqIdx 1) 
      (progn 
        (setq k 1)
        (while (< k seqIdx) 
          (setq res (ez:AutoIncStr res))
          (setq k (1+ k))
        )
        (if (= res pat) 
          (setq res (strcat pat "_" nnStr))
        )
      )
    )
  )

  (if (= (strcase (substr res (max 1 (- (strlen res) 3)))) ".DXF") 
    (setq res (substr res 1 (- (strlen res) 4)))
  )
  (strcat res ".dxf")
)

(defun ez:FormatSapFileName (pat idx startVal stepVal customTag) 
  (ez:FormatSapFileNameEx pat idx 1 idx startVal stepVal "0" *ez-mem:sapColNames* 
                          customTag
  )
)

(defun ez:BuildPreviewText (pat colNames startVal stepVal resetVal / s1 s2 s3) 
  (setq s1 (ez:FormatSapFileNameEx pat 1 1 1 startVal stepVal resetVal colNames nil)
        s2 (ez:FormatSapFileNameEx pat 2 1 2 startVal stepVal resetVal colNames nil)
        s3 (ez:FormatSapFileNameEx pat 5 2 1 startVal stepVal resetVal colNames nil)
  )
  (strcat "Preview: (K1-B1) " s1 "  |  (K1-B2) " s2 "  |  (K2-B1) " s3)
)

;; ==============================================================================
;; [ SECTION 8.9.3: TURBO SANITIZER, EXACT LAYER & FAST CLUSTERING ENGINE ]
;; ==============================================================================

(defun ez:MakeCanonicalLineKey (p1 p2 / a b cPt) 
  (setq a (ez:Ensure3D p1)
        b (ez:Ensure3D p2)
  )
  (if 
    (or (> (car a) (+ (car b) 1e-4)) 
        (and (<= (abs (- (car a) (car b))) 1e-4) (> (cadr a) (+ (cadr b) 1e-4)))
        (and (<= (abs (- (car a) (car b))) 1e-4) 
             (<= (abs (- (cadr a) (cadr b))) 1e-4)
             (> (caddr a) (+ (caddr b) 1e-4))
        )
    )
    (setq cPt a
          a   b
          b   cPt
    )
  )
  (strcat 
    (rtos (car a) 2 2)
    ","
    (rtos (cadr a) 2 2)
    ","
    (rtos (caddr a) 2 2)
    "|"
    (rtos (car b) 2 2)
    ","
    (rtos (cadr b) 2 2)
    ","
    (rtos (caddr b) 2 2)
  )
)

(defun ez:SanitizeSelection (ss doSanitize / i ent ed typ lay col newLine allLines 
                             cleanEnts polyCnt dupCnt e1 p1 p2 pKey maxCount par 
                             endPar keyedLines sortedLines prevKey item uIdx
                            ) 
  (setq i         0
        polyCnt   0
        dupCnt    0
        allLines  nil
        cleanEnts nil
        maxCount  (if ss (sslength ss) 0)
  )

  (while (< i maxCount) 
    (setq ent (ssname ss i)
          ed  (entget ent)
          typ (cdr (assoc 0 ed))
          lay (cdr (assoc 8 ed))
          col (cdr (assoc 62 ed))
    )
    (cond 
      ((wcmatch typ "3DFACE,MESH,REGION,POINT")
       (setq cleanEnts (cons ent cleanEnts))
      )
      ((and (= doSanitize "1") (wcmatch typ "LWPOLYLINE,POLYLINE"))
       (progn 
         (setq par    (fix (vlax-curve-getStartParam ent))
               endPar (fix (vlax-curve-getEndParam ent))
         )
         (if (> (- endPar par) 1000) (setq endPar (+ par 1000)))
         (while (< par endPar) 
           (setq p1 (vlax-curve-getPointAtParam ent (float par))
                 p2 (vlax-curve-getPointAtParam ent (float (1+ par)))
           )
           (if (and p1 p2 (> (distance p1 p2) 1e-4)) 
             (progn 
               (setq newLine (ez:MakeLine p1 p2 lay col))
               (if newLine 
                 (setq allLines (cons newLine allLines))
               )
             )
           )
           (setq par (1+ par))
         )
         (entdel ent)
         (setq polyCnt (1+ polyCnt))
       )
      )
      ((= typ "LINE")
       (setq allLines (cons ent allLines))
      )
      ((wcmatch typ "TEXT,MTEXT") nil)
      (T
       (setq cleanEnts (cons ent cleanEnts))
      )
    )
    (setq i (1+ i))
  )

  (setq keyedLines nil
        uIdx       0
  )
  (foreach e1 allLines 
    (if (and e1 (setq ed (entget e1))) 
      (progn 
        (setq p1 (ez:Ensure3D (cdr (assoc 10 ed)))
              p2 (ez:Ensure3D (cdr (assoc 11 ed)))
        )
        (if (<= (distance p1 p2) 1e-3) 
          (progn (entdel e1) (setq dupCnt (1+ dupCnt)))
          (if (= doSanitize "1") 
            (setq uIdx       (1+ uIdx)
                  pKey       (ez:MakeCanonicalLineKey p1 p2)
                  keyedLines (cons (list pKey uIdx e1) keyedLines)
            )
            (setq cleanEnts (cons e1 cleanEnts))
          )
        )
      )
    )
  )

  (if (and (= doSanitize "1") keyedLines) 
    (progn 
      (setq sortedLines (vl-sort keyedLines 
                                 '(lambda (a b) 
                                    (if (= (car a) (car b)) 
                                      (< (cadr a) (cadr b))
                                      (< (car a) (car b))
                                    )
                                  )
                        )
            prevKey     nil
      )
      (foreach item sortedLines 
        (if (and prevKey (= (car item) prevKey)) 
          (progn 
            (entdel (caddr item))
            (setq dupCnt (1+ dupCnt))
          )
          (progn 
            (setq prevKey   (car item)
                  cleanEnts (cons (caddr item) cleanEnts)
            )
          )
        )
      )
    )
  )

  (list (reverse cleanEnts) polyCnt dupCnt)
)

(defun ez:BBoxOverlapXY2 (b1 b2 gapX gapY) 
  (not 
    (or (> (- (caar b1) gapX) (+ (caadr b2) gapX)) 
        (< (+ (caadr b1) gapX) (- (caar b2) gapX))
        (> (- (cadar b1) gapY) (+ (cadadr b2) gapY))
        (< (+ (cadadr b1) gapY) (- (cadar b2) gapY))
    )
  )
)

(defun ez:SafeSortClusters (clusters valFunc descP / tagged idx sorted) 
  (setq idx    0
        tagged nil
  )
  (foreach c clusters 
    (setq idx    (1+ idx)
          tagged (cons (list (float (apply valFunc (list (car c)))) idx c) tagged)
    )
  )
  (setq sorted (vl-sort tagged 
                        (if descP 
                          '(lambda (a b) 
                             (if (<= (abs (- (car a) (car b))) 1e-6) 
                               (< (cadr a) (cadr b))
                               (> (car a) (car b))
                             )
                           )
                          '(lambda (a b) 
                             (if (<= (abs (- (car a) (car b))) 1e-6) 
                               (< (cadr a) (cadr b))
                               (< (car a) (car b))
                             )
                           )
                        )
               )
  )
  (mapcar 'caddr sorted)
)

(defun ez:ClusterBridgesGrid (ssOrList clusterMode gapX gapY sortOrder / entList e ed 
                              bBox clusters maxEntSpan dx dy autoTol tolX tolY 
                              mergedChanged newClusters c1 rest merged c2 colGroups 
                              placed g gMinX gMaxX gWid newColGroups colIdx rowIdx 
                              gridItems item
                             ) 
  (setq entList    (if (= (type ssOrList) 'PICKSET) 
                     (ez:SS->EntList ssOrList)
                     ssOrList
                   )
        clusters   nil
        maxEntSpan 0.0
  )

  (foreach e entList 
    (if 
      (and e (setq ed (entget e)) (not (wcmatch (cdr (assoc 0 ed)) "TEXT,MTEXT")))
      (if (setq bBox (ez:GetEntBBox e)) 
        (progn 
          (setq dx         (- (ez:BBoxMaxX bBox) (ez:BBoxMinX bBox))
                dy         (- (ez:BBoxMaxY bBox) (ez:BBoxMinY bBox))
                maxEntSpan (max maxEntSpan dx dy)
                clusters   (cons (list bBox (list e)) clusters)
          )
        )
      )
    )
  )

  (setq clusters (ez:SafeSortClusters clusters 'ez:BBoxMinX nil))

  (setq autoTol (max 1e-3 (* 0.005 (max 1.0 maxEntSpan))))
  (if (= clusterMode "AutoSmart") 
    (setq tolX autoTol
          tolY autoTol
    )
    (setq tolX (/ (max 1e-3 gapX) 2.0)
          tolY (/ (max 1e-3 gapY) 2.0)
    )
  )

  (setq mergedChanged T)
  (while mergedChanged 
    (setq mergedChanged nil
          newClusters   nil
    )
    (while clusters 
      (setq c1     (car clusters)
            rest   (cdr clusters)
            merged nil
      )
      (foreach c2 rest 
        (if (ez:BBoxOverlapXY2 (car c1) (car c2) tolX tolY) 
          (setq c1            (list (ez:MergeBBox3D (car c1) (car c2)) 
                                    (append (cadr c1) (cadr c2))
                              )
                mergedChanged T
          )
          (setq merged (cons c2 merged))
        )
      )
      (setq newClusters (cons c1 newClusters)
            clusters    (reverse merged)
      )
    )
    (setq clusters (reverse newClusters))
  )

  (setq clusters (ez:SafeSortClusters clusters 'ez:BBoxMidX nil))

  (setq colGroups nil)
  (foreach c1 clusters 
    (setq dx           (ez:BBoxMidX (car c1))
          placed       nil
          newColGroups nil
    )
    (foreach g colGroups 
      (setq gMinX (ez:BBoxMinX (car g))
            gMaxX (ez:BBoxMaxX (car g))
            gWid  (- gMaxX gMinX)
      )
      (if 
        (and (not placed) 
             (>= dx (- gMinX (* 0.25 gWid)))
             (<= dx (+ gMaxX (* 0.25 gWid)))
        )
        (setq newColGroups (cons 
                             (list (ez:MergeBBox3D (car g) (car c1)) 
                                   (append (cadr g) (list c1))
                             )
                             newColGroups
                           )
              placed       T
        )
        (setq newColGroups (cons g newColGroups))
      )
    )
    (if (not placed) 
      (setq colGroups (append colGroups (list (list (car c1) (list c1)))))
      (setq colGroups (reverse newColGroups))
    )
  )

  (setq gridItems nil
        colIdx    1
  )
  (foreach g colGroups 
    (setq rest   (ez:SafeSortClusters 
                   (cadr g)
                   'ez:BBoxMidY
                   (/= sortOrder "ColBotUp")
                 )
          rowIdx 1
    )
    (foreach item rest 
      (setq gridItems (cons (list colIdx rowIdx (car item) (cadr item)) gridItems)
            rowIdx    (1+ rowIdx)
      )
    )
    (setq colIdx (1+ colIdx))
  )
  (setq gridItems (reverse gridItems))

  (if (= sortOrder "RowLeftRight") 
    (setq gridItems (vl-sort gridItems 
                             '(lambda (a b) 
                                (if (/= (cadr a) (cadr b)) 
                                  (< (cadr a) (cadr b))
                                  (< (car a) (car b))
                                )
                              )
                    )
    )
  )
  gridItems
)

(defun ez:ClusterGeneralSS (ssOrList gapTol / gridItems) 
  (setq gridItems (ez:ClusterBridgesGrid ssOrList "CustomXY" gapTol gapTol 
                                         "ColTopDown"
                  )
  )
  (mapcar '(lambda (x) (nth 3 x)) gridItems)
)

(defun ez:GetEntsMinPoint3D (entList / minX minY minZ ed p1 p2 typ) 
  (setq minX 1e99
        minY 1e99
        minZ 1e99
  )
  (foreach e entList 
    (if (setq ed (entget e)) 
      (progn 
        (setq typ (cdr (assoc 0 ed)))
        (cond 
          ((= typ "3DFACE")
           (foreach ptCode '(10 11 12 13) 
             (setq p1 (cdr (assoc ptCode ed)))
             (if p1 
               (setq minX (min minX (car p1))
                     minY (min minY (cadr p1))
                     minZ (min minZ (if (caddr p1) (caddr p1) 0.0))
               )
             )
           )
          )
          (T
           (setq p1 (cdr (assoc 10 ed))
                 p2 (cdr (assoc 11 ed))
           )
           (foreach p (list p1 p2) 
             (if p 
               (setq minX (min minX (car p))
                     minY (min minY (cadr p))
                     minZ (min minZ (if (caddr p) (caddr p) 0.0))
               )
             )
           )
          )
        )
      )
    )
  )
  (if (< minX 1e98) (list minX minY minZ) '(0.0 0.0 0.0))
)

(defun ez:MoveEntList3D (entList fromPt toPt / dx dy dz vFrom vTo e ed typ) 
  (setq fromPt (ez:Ensure3D fromPt)
        toPt   (ez:Ensure3D toPt)
        dx     (- (car toPt) (car fromPt))
        dy     (- (cadr toPt) (cadr fromPt))
        dz     (- (caddr toPt) (caddr fromPt))
  )
  (if (> (+ (abs dx) (abs dy) (abs dz)) 1e-6) 
    (progn 
      (setq vFrom nil
            vTo   nil
      )
      (foreach e entList 
        (if (and e (setq ed (entget e))) 
          (progn 
            (setq typ (cdr (assoc 0 ed)))
            (cond 
              ((= typ "LINE")
               (setq ed (subst (cons 10 (ez:ShiftPt (cdr (assoc 10 ed)) dx dy dz)) 
                               (assoc 10 ed)
                               ed
                        )
                     ed (subst (cons 11 (ez:ShiftPt (cdr (assoc 11 ed)) dx dy dz)) 
                               (assoc 11 ed)
                               ed
                        )
               )
               (entmod ed)
              )
              ((= typ "POINT")
               (setq ed (subst (cons 10 (ez:ShiftPt (cdr (assoc 10 ed)) dx dy dz)) 
                               (assoc 10 ed)
                               ed
                        )
               )
               (entmod ed)
              )
              ((= typ "3DFACE")
               (foreach code '(10 11 12 13) 
                 (if (assoc code ed) 
                   (setq ed (subst 
                              (cons code 
                                    (ez:ShiftPt (cdr (assoc code ed)) dx dy dz)
                              )
                              (assoc code ed)
                              ed
                            )
                   )
                 )
               )
               (entmod ed)
              )
              (T
               (if (not vFrom) 
                 (setq vFrom (vlax-3d-point fromPt)
                       vTo   (vlax-3d-point toPt)
                 )
               )
               (vl-catch-all-apply 'vla-Move 
                                   (list (vlax-ename->vla-object e) vFrom vTo)
               )
              )
            )
          )
        )
      )
    )
  )
)

(defun ez:WriteR12DxfFile (dxfPath entList isFullDwg zeroOrigin / ssClean e basePt 
                           oldFd oldCmd oldBlip oldOsm
                          ) 
  (if (findfile dxfPath) 
    (vl-file-delete dxfPath)
  )

  (setq oldFd   (getvar "FILEDIA")
        oldCmd  (getvar "CMDECHO")
        oldBlip (getvar "BLIPMODE")
        oldOsm  (getvar "OSMODE")
  )
  (setvar "FILEDIA" 0)
  (setvar "CMDECHO" 0)
  (setvar "BLIPMODE" 0)
  (setvar "OSMODE" 0)

  (if isFullDwg 
    (if (findfile dxfPath) 
      (command "_.dxfout" dxfPath "_Yes" "_Version" "_2004" "16")
      (command "_.dxfout" dxfPath "_Version" "_2004" "16")
    )
    (progn 
      (setq ssClean (ssadd))
      (foreach e entList 
        (if (and e (entget e)) 
          (ssadd e ssClean)
        )
      )
      (if (> (sslength ssClean) 0) 
        (progn 
          (if (= zeroOrigin "1") 
            (progn 
              (setq basePt (ez:GetEntsMinPoint3D entList))
              (ez:MoveEntList3D entList basePt '(0.0 0.0 0.0))
            )
          )

          (if (findfile dxfPath) 
            (command "_.dxfout" dxfPath "_Yes" "_Version" "_2004" "_Objects" ssClean 
                     "" "16"
            )
            (command "_.dxfout" dxfPath "_Version" "_2004" "_Objects" ssClean "" "16")
          )

          (if (= zeroOrigin "1") 
            (ez:MoveEntList3D entList '(0.0 0.0 0.0) basePt)
          )
        )
      )
    )
  )

  (setvar "FILEDIA" oldFd)
  (setvar "CMDECHO" oldCmd)
  (setvar "BLIPMODE" oldBlip)
  (setvar "OSMODE" oldOsm)
  (findfile dxfPath)
)

;; ==============================================================================
;; [ SECTION 8.9.4: DCL INTERACTIVE STUDIO DIALOG ]
;; ==============================================================================

(defun ez:OpenSapStudioDCL (/ dclFile f dclId dlgDone runFlag pickedDir status 
                            ez:_SyncSapDclPreview ez:_SaveSapDclState
                           ) 
  (if (= *ez-mem:sapOutDir* "") 
    (setq *ez-mem:sapOutDir* (getvar "DWGPREFIX"))
  )

  (setq dclFile (vl-filename-mktemp "ez_sap_studio.dcl")
        f       (open dclFile "w")
  )

  (write-line "ez_sap_studio : dialog {" f)
  (write-line "  label = \"ERZYSH EZSAP v3.6 — Turbo Smart Grid & 3DFACE DXF Studio\";" 
              f
  )
  (write-line "  width = 84;" f)

  (write-line "  : boxed_column {" f)
  (write-line "    label = \"1. Mode Seleksi & Pengelompokan Jembatan (Line + 3DFACE)\";" 
              f
  )
  (write-line "    : radio_column {" f)
  (write-line "      key = \"sel_mode\";" f)
  (write-line "      : radio_button { key = \"AutoCluster\"; label = \"Auto-Cluster Grid  : Blok banyak jembatan sekaligus (1 Kolom / 1 Baris / Seluruh Matriks)\"; }" 
              f
  )
  (write-line "      : radio_button { key = \"MultiPick\"; label = \"Multi-Pick Loop    : Pilih jembatan satu per satu secara manual (ENTER kosong = Selesai)\"; }" 
              f
  )
  (write-line "      : radio_button { key = \"Single\"; label = \"Single Model       : Pilih 1 model jembatan saja lalu langsung export\"; }" 
              f
  )
  (write-line "      : radio_button { key = \"FullDwg\"; label = \"Full DWG           : Export seluruh isi ruang gambar DWG saat ini\"; }" 
              f
  )
  (write-line "    }" f)
  (write-line "    : row {" f)
  (write-line "      : popup_list { key = \"sort_order\"; label = \"Urutan Grid:\"; edit_width = 34; }" 
              f
  )
  (write-line "      : popup_list { key = \"cluster_mode\"; label = \"Deteksi Pisah:\"; edit_width = 26; }" 
              f
  )
  (write-line "    }" f)
  (write-line "  }" f)

  (write-line "  : boxed_column {" f)
  (write-line "    label = \"2. Base Folder Penyimpanan DXF\";" f)
  (write-line "    : edit_box { key = \"out_dir\"; label = \"Folder Tujuan:\"; edit_width = 62; }" 
              f
  )
  (write-line "    : row {" f)
  (write-line "      : button { key = \"btn_browse\"; label = \"Pilih Folder (Browse)...\"; width = 28; }" 
              f
  )
  (write-line "      : button { key = \"btn_dwgdir\"; label = \"Reset ke Folder DWG Aktif\"; width = 28; }" 
              f
  )
  (write-line "    }" f)
  (write-line "  }" f)

  (write-line "  : boxed_column {" f)
  (write-line "    label = \"3. Pola Nama File & Label Kolom Matriks\";" f)
  (write-line "    : edit_box { key = \"name_pat\"; label = \"Pola Nama File:\"; edit_width = 60; }" 
              f
  )
  (write-line "    : edit_box { key = \"col_names\"; label = \"Daftar Nama Kolom {COL} (pisahkan koma):\"; edit_width = 44; }" 
              f
  )
  (write-line "    : row {" f)
  (write-line "      : edit_box { key = \"start_val\"; label = \"Awal {VAL}:\"; edit_width = 6; }" 
              f
  )
  (write-line "      : edit_box { key = \"step_val\"; label = \"Step (+):\"; edit_width = 6; }" 
              f
  )
  (write-line "      : button { key = \"btn_preset1\"; label = \"Preset Matriks: MODEL {COL} 1.{VAL}\"; }" 
              f
  )
  (write-line "      : button { key = \"btn_preset2\"; label = \"Preset Biasa: MODEL 1.{VAL}\"; }" 
              f
  )
  (write-line "    }" f)
  (write-line "    : toggle { key = \"opt_resetval\"; label = \"Reset angka {VAL} kembali ke Nilai Awal setiap berpindah Kolom / Baris baru\"; }" 
              f
  )
  (write-line "    : text { key = \"txt_tokens\"; label = \"Token: {COL}=Nama Kolom | {ROW}=Baris | {VAL}=Angka | {DWG}=Nama File | {N}=1,2 | {NN}=01,02\"; }" 
              f
  )
  (write-line "    : text { key = \"txt_preview\"; label = \"Preview: -\"; }" f)
  (write-line "  }" f)

  (write-line "  : boxed_column {" f)
  (write-line "    label = \"4. Opsi Geometri & Sanitasi SAP2000\";" f)
  (write-line "    : toggle { key = \"opt_sanitize\"; label = \"Turbo Pecah Polyline jadi LINE & Hapus Duplikat (Layer asli & 3DFACE aman)\"; }" 
              f
  )
  (write-line "    : toggle { key = \"opt_origin\"; label = \"Auto-Zero Origin (0,0,0): Geser tumpuan tiap jembatan ke (0,0,0) di DXF tanpa ubah DWG\"; }" 
              f
  )
  (write-line "    : toggle { key = \"opt_asktag\"; label = \"Tanyakan input label {TAG} secara manual untuk setiap jembatan\"; }" 
              f
  )
  (write-line "  }" f)

  (write-line "  : row {" f)
  (write-line "    : button { key = \"accept\"; label = \"JALANKAN EZSAP TURBO & PILIH OBJEK\"; is_default = true; width = 38; }" 
              f
  )
  (write-line "    : button { key = \"btn_help\"; label = \"? Panduan\"; width = 16; }" 
              f
  )
  (write-line "    : button { key = \"cancel\"; label = \"Batal\"; is_cancel = true; width = 14; }" 
              f
  )
  (write-line "  }" f)
  (write-line "}" f)
  (close f)

  (setq dclId   (load_dialog dclFile)
        dlgDone nil
        runFlag nil
  )

  (defun ez:_SyncSapDclPreview () 
    (set_tile "txt_preview" 
              (ez:BuildPreviewText 
                (get_tile "name_pat")
                (get_tile "col_names")
                (atoi (get_tile "start_val"))
                (max 1 (atoi (get_tile "step_val")))
                (get_tile "opt_resetval")
              )
    )
  )

  (defun ez:_SaveSapDclState () 
    (setq *ez-mem:sapSelMode*     (get_tile "sel_mode")
          *ez-mem:sapSortOrder*   (cond 
                                    ((= (get_tile "sort_order") "1") "ColBotUp")
                                    ((= (get_tile "sort_order") "2")
                                     "RowLeftRight"
                                    )
                                    (T "ColTopDown")
                                  )
          *ez-mem:sapClusterMode* (if (= (get_tile "cluster_mode") "1") 
                                    "CustomXY"
                                    "AutoSmart"
                                  )
          *ez-mem:sapOutDir*      (ez:NormalizeDirPath (get_tile "out_dir"))
          *ez-mem:sapNamePat*     (get_tile "name_pat")
          *ez-mem:sapColNames*    (get_tile "col_names")
          *ez-mem:sapStartVal*    (atoi (get_tile "start_val"))
          *ez-mem:sapStepVal*     (if (= (atoi (get_tile "step_val")) 0) 
                                    1
                                    (atoi (get_tile "step_val"))
                                  )
          *ez-mem:sapResetVal*    (get_tile "opt_resetval")
          *ez-mem:sapSanitize*    (get_tile "opt_sanitize")
          *ez-mem:sapZeroOrigin*  (get_tile "opt_origin")
          *ez-mem:sapAskTag*      (get_tile "opt_asktag")
    )
  )

  (while (not dlgDone) 
    (if (not (new_dialog "ez_sap_studio" dclId)) 
      (setq dlgDone T)
      (progn 
        (start_list "sort_order")
        (add_list "Per-Kolom (Atas -> Bawah, lalu Kiri -> Kanan)")
        (add_list "Per-Kolom (Bawah -> Atas, lalu Kiri -> Kanan)")
        (add_list "Per-Baris (Kiri -> Kanan, lalu Atas -> Bawah)")
        (end_list)

        (start_list "cluster_mode")
        (add_list "Auto-Smart (Otomatis Deteksi Jembatan)")
        (add_list "Custom Gap X & Y (Manual / Ukur di Layar)")
        (end_list)

        (set_tile "sel_mode" *ez-mem:sapSelMode*)
        (set_tile "sort_order" 
                  (cond 
                    ((= *ez-mem:sapSortOrder* "ColBotUp") "1")
                    ((= *ez-mem:sapSortOrder* "RowLeftRight") "2")
                    (T "0")
                  )
        )
        (set_tile "cluster_mode" 
                  (if (= *ez-mem:sapClusterMode* "CustomXY") "1" "0")
        )
        (set_tile "out_dir" (ez:NormalizeDirPath *ez-mem:sapOutDir*))
        (set_tile "name_pat" *ez-mem:sapNamePat*)
        (set_tile "col_names" *ez-mem:sapColNames*)
        (set_tile "start_val" (itoa *ez-mem:sapStartVal*))
        (set_tile "step_val" (itoa *ez-mem:sapStepVal*))
        (set_tile "opt_resetval" *ez-mem:sapResetVal*)
        (set_tile "opt_sanitize" *ez-mem:sapSanitize*)
        (set_tile "opt_origin" *ez-mem:sapZeroOrigin*)
        (set_tile "opt_asktag" *ez-mem:sapAskTag*)
        (ez:_SyncSapDclPreview)

        (action_tile "name_pat" "(ez:_SyncSapDclPreview)")
        (action_tile "col_names" "(ez:_SyncSapDclPreview)")
        (action_tile "start_val" "(ez:_SyncSapDclPreview)")
        (action_tile "step_val" "(ez:_SyncSapDclPreview)")
        (action_tile "opt_resetval" "(ez:_SyncSapDclPreview)")
        (action_tile "cluster_mode" "(ez:_SyncSapDclPreview)")

        (action_tile "btn_preset1" 
                     "(set_tile \"name_pat\" \"MODEL {COL} 1.{VAL}\")(set_tile \"opt_resetval\" \"1\")(ez:_SyncSapDclPreview)"
        )
        (action_tile "btn_preset2" 
                     "(set_tile \"name_pat\" \"MODEL 1.{VAL}\")(set_tile \"opt_resetval\" \"0\")(ez:_SyncSapDclPreview)"
        )
        (action_tile "btn_dwgdir" "(set_tile \"out_dir\" (getvar \"DWGPREFIX\"))")
        (action_tile "btn_browse" "(ez:_SaveSapDclState)(done_dialog 2)")
        (action_tile "btn_help" "(ez:_SaveSapDclState)(done_dialog 3)")
        (action_tile "accept" "(ez:_SaveSapDclState)(done_dialog 1)")
        (action_tile "cancel" "(done_dialog 0)")

        (setq status (start_dialog))
        (cond 
          ((= status 1)
           (setq runFlag T
                 dlgDone T
           )
          )
          ((= status 2)
           (setq pickedDir (ez:BrowseFolderDialog "Pilih Base Folder Output DXF:"))
           (if pickedDir (setq *ez-mem:sapOutDir* pickedDir))
          )
          ((= status 3)
           (ez:ShowSapHelp)
          )
          (T
           (setq dlgDone T)
          )
        )
      )
    )
  )

  (unload_dialog dclId)
  (vl-file-delete dclFile)
  runFlag
)

;; ==============================================================================
;; [ SECTION 8.9.5: MAIN TURBO EXECUTION ENGINE (ALL 4 MODES SUPPORTED) ]
;; ==============================================================================

(defun ez:ExecuteSapBatch (ezDoc useDialog / outDir idx loopAct ss sanRes cleanEnts 
                           customTag fileName fullPath exportedFiles gridItems item 
                           colIdx rowIdx cEnts maxCol maxRow totalPoly totalDup tStart 
                           tElapsed gapX gapY
                          ) 
  (setq tStart (getvar "DATE"))
  (ez:Log "SAP2000 3D TURBO GRID SANITIZER & DXF STUDIO (EZSAP v3.6)" "H")

  (if (or (not useDialog) (ez:OpenSapStudioDCL)) 
    (progn 
      (setq outDir (ez:NormalizeDirPath *ez-mem:sapOutDir*))
      (ez:EnsureDirectory outDir)
      (setq exportedFiles nil
            totalPoly     0
            totalDup      0
      )

      (cond 
        ((= *ez-mem:sapSelMode* "AutoCluster")
         (if (= *ez-mem:sapClusterMode* "CustomXY") 
           (progn 
             (setq gapX (getdist 
                          (strcat "\n    Masukkan Toleransi Gabung Arah Horizontal X <" 
                                  (rtos *ez-mem:sapClusterGap* 2 2)
                                  ">: "
                          )
                        )
             )
             (if (and gapX (> gapX 0.0)) (setq *ez-mem:sapClusterGap* gapX))
             (setq gapY (getdist 
                          (strcat "\n    Masukkan Toleransi Gabung Arah Vertikal Y <" 
                                  (rtos *ez-mem:sapClusterGapY* 2 2)
                                  ">: "
                          )
                        )
             )
             (if (and gapY (> gapY 0.0)) (setq *ez-mem:sapClusterGapY* gapY))
           )
         )
         (princ "\n=========================================================================")
         (princ "\n (MODE AUTO-CLUSTER GRID) Blok seluruh jembatan matriks (LINE / POLYLINE / 3DFACE):")
         (princ "\n=========================================================================")
         (setq ss (ssget '((0 . "LINE,LWPOLYLINE,POLYLINE,3DFACE,MESH,REGION,POINT"))))
         (if ss 
           (progn 
             (princ "\n(TURBO) Menyaring, memecah Polyline, & menghapus garis duplikat...")
             (setq sanRes    (ez:SanitizeSelection ss *ez-mem:sapSanitize*)
                   cleanEnts (nth 0 sanRes)
                   totalPoly (nth 1 sanRes)
                   totalDup  (nth 2 sanRes)
                   gridItems (ez:ClusterBridgesGrid cleanEnts *ez-mem:sapClusterMode* 
                                                    *ez-mem:sapClusterGap* *ez-mem:sapClusterGapY* 
                                                    *ez-mem:sapSortOrder*
                             )
                   maxCol    0
                   maxRow    0
             )
             (foreach item gridItems 
               (setq maxCol (max maxCol (nth 0 item))
                     maxRow (max maxRow (nth 1 item))
               )
             )

             (princ "\n-------------------------------------------------------------------------")
             (ez:Log 
               (strcat "Terdeteksi " 
                       (itoa (length gridItems))
                       " Model Jembatan dalam Matriks ("
                       (itoa maxCol)
                       " Kolom x "
                       (itoa maxRow)
                       " Baris)."
               )
               "I"
             )
             (princ "\nMemulai Turbo Export ke DXF...")

             (setq idx 1)
             (foreach item gridItems 
               (setq colIdx (nth 0 item)
                     rowIdx (nth 1 item)
                     cEnts  (nth 3 item)
               )
               (if (= *ez-mem:sapAskTag* "1") 
                 (setq customTag (getstring T 
                                            (strcat "\nMasukkan Label {TAG} untuk Jembatan #" 
                                                    (itoa idx)
                                                    " (Kolom "
                                                    (itoa colIdx)
                                                    ", Baris "
                                                    (itoa rowIdx)
                                                    "): "
                                            )
                                 )
                 )
                 (setq customTag nil)
               )
               (setq fileName (ez:FormatSapFileNameEx *ez-mem:sapNamePat* idx colIdx 
                                                      rowIdx *ez-mem:sapStartVal* *ez-mem:sapStepVal* 
                                                      *ez-mem:sapResetVal* *ez-mem:sapColNames* customTag
                              )
                     fullPath (strcat outDir fileName)
               )
               (if (ez:WriteR12DxfFile fullPath cEnts nil *ez-mem:sapZeroOrigin*) 
                 (progn 
                   (setq exportedFiles (cons fullPath exportedFiles))
                   (princ 
                     (strcat "\n  -> (" 
                             (itoa idx)
                             "/"
                             (itoa (length gridItems))
                             ") Tersimpan: "
                             fileName
                     )
                   )
                 )
               )
               (setq idx (1+ idx))
             )
           )
         )
        )

        ((= *ez-mem:sapSelMode* "MultiPick")
         (princ "\n=========================================================================")
         (princ "\n (MODE MULTI-PICK LOOP) Blok jembatan satu per satu (Tekan ENTER kosong jika selesai):")
         (princ "\n=========================================================================")
         (setq idx     1
               loopAct T
         )
         (while loopAct 
           (princ 
             (strcat "\n>>> Blok Jembatan #" 
                     (itoa idx)
                     " untuk diekspor ke DXF (atau tekan ENTER jika selesai): "
             )
           )
           (setq ss (ssget '((0 . "LINE,LWPOLYLINE,POLYLINE,3DFACE,MESH,REGION,POINT"))))
           (if ss 
             (progn 
               (setq sanRes    (ez:SanitizeSelection ss *ez-mem:sapSanitize*)
                     cleanEnts (nth 0 sanRes)
                     totalPoly (+ totalPoly (nth 1 sanRes))
                     totalDup  (+ totalDup (nth 2 sanRes))
               )
               (if (= *ez-mem:sapAskTag* "1") 
                 (setq customTag (getstring T 
                                            (strcat "\nMasukkan Label {TAG} untuk Jembatan #" 
                                                    (itoa idx)
                                                    ": "
                                            )
                                 )
                 )
                 (setq customTag nil)
               )
               (setq fileName (ez:FormatSapFileNameEx *ez-mem:sapNamePat* idx 1 idx 
                                                      *ez-mem:sapStartVal* *ez-mem:sapStepVal* "0" 
                                                      *ez-mem:sapColNames* customTag
                              )
                     fullPath (strcat outDir fileName)
               )
               (if 
                 (ez:WriteR12DxfFile fullPath cleanEnts nil *ez-mem:sapZeroOrigin*)
                 (progn 
                   (setq exportedFiles (cons fullPath exportedFiles))
                   (ez:Log 
                     (strcat "Jembatan #" 
                             (itoa idx)
                             " berhasil diekspor -> "
                             fileName
                     )
                     "S"
                   )
                 )
               )
               (setq idx (1+ idx))
             )
             (setq loopAct nil)
           )
         )
        )

        ((= *ez-mem:sapSelMode* "Single")
         (princ "\n>>> (MODE SINGLE MODEL) Blok 1 model jembatan yang akan diekspor ke DXF: ")
         (setq ss (ssget '((0 . "LINE,LWPOLYLINE,POLYLINE,3DFACE,MESH,REGION,POINT"))))
         (if ss 
           (progn 
             (setq sanRes    (ez:SanitizeSelection ss *ez-mem:sapSanitize*)
                   cleanEnts (nth 0 sanRes)
                   totalPoly (nth 1 sanRes)
                   totalDup  (nth 2 sanRes)
             )
             (if (= *ez-mem:sapAskTag* "1") 
               (setq customTag (getstring T 
                                          "\nMasukkan Label {TAG} untuk model ini: "
                               )
               )
               (setq customTag nil)
             )
             (setq fileName (ez:FormatSapFileNameEx *ez-mem:sapNamePat* 1 1 1 
                                                    *ez-mem:sapStartVal* *ez-mem:sapStepVal* "0" 
                                                    *ez-mem:sapColNames* customTag
                            )
                   fullPath (strcat outDir fileName)
             )
             (if (ez:WriteR12DxfFile fullPath cleanEnts nil *ez-mem:sapZeroOrigin*) 
               (setq exportedFiles (cons fullPath exportedFiles))
             )
           )
         )
        )

        ((= *ez-mem:sapSelMode* "FullDwg")
         (setq ss (ssget "_X" 
                         '((410 . "Model")
                           (0 . "LINE,LWPOLYLINE,POLYLINE,3DFACE,MESH,REGION,POINT")
                          )
                  )
         )
         (if (and ss (= *ez-mem:sapSanitize* "1")) 
           (setq sanRes    (ez:SanitizeSelection ss "1")
                 totalPoly (nth 1 sanRes)
                 totalDup  (nth 2 sanRes)
           )
         )
         (if (= *ez-mem:sapAskTag* "1") 
           (setq customTag (getstring T 
                                      "\nMasukkan Label {TAG} untuk file DWG ini: "
                           )
           )
           (setq customTag nil)
         )
         (setq fileName (ez:FormatSapFileNameEx *ez-mem:sapNamePat* 1 1 1 
                                                *ez-mem:sapStartVal* *ez-mem:sapStepVal* "0" 
                                                *ez-mem:sapColNames* customTag
                        )
               fullPath (strcat outDir fileName)
         )
         (if (ez:WriteR12DxfFile fullPath nil T "0") 
           (setq exportedFiles (cons fullPath exportedFiles))
         )
        )
      )

      (if exportedFiles 
        (progn 
          (setq exportedFiles (reverse exportedFiles)
                tElapsed      (* 86400.0 (- (getvar "DATE") tStart))
          )
          (princ "\n=========================================================================")
          (princ 
            (strcat "\n  (EZSAP TURBO SELESAI) " 
                    (itoa (length exportedFiles))
                    " File DXF Berhasil Diekspor dalam "
                    (rtos tElapsed 2 2)
                    " detik!"
            )
          )
          (princ 
            (strcat "\n  Sanitasi : " 
                    (itoa totalPoly)
                    " Polyline dipecah jadi LINE, "
                    (itoa totalDup)
                    " Garis Duplikat/Nol dibersihkan."
            )
          )
          (princ (strcat "\n  Lokasi   : " outDir))
          (princ "\n=========================================================================\n")
        )
        (ez:Log "Tidak ada file DXF yang diekspor." "I")
      )
    )
    (ez:Log "EZSAP Studio dibatalkan." "I")
  )
)

(defun ez:RunSapPrep3D (ezDoc) 
  (ez:ExecuteSapBatch ezDoc T)
)

(defun ez:RunSapPrepQuick (ezDoc) 
  (ez:ExecuteSapBatch ezDoc nil)
)

(defun c:EZSAPQ () (ez:RunProtected 'ez:RunSapPrepQuick))
(defun c:EZSAPHELP () (ez:ShowSapHelp))

;; ==============================================================================
;; [ SECTION 9: MAIN ROUTER, HELP DASHBOARD & ALIASES ]
;; ==============================================================================

(defun ez:ShowMainHelp () 
  (textscr)
  (princ "\n===============================================================================")
  (princ "\n   ERZYSH TOOLKIT v3.6 — MASTER COMMAND & WORKFLOW CHEAT SHEET (AutoCAD 2024)")
  (princ "\n===============================================================================")
  (princ "\n  (A) 2D ARCH BRIDGE & HANGER MODELING SUITE (URUTAN KERJA 2D)")
  (princ "\n      1. EZAG     : Parabolic / Circular Arch Generator (Busur + Tie-Beam N Segmen)")
  (princ "\n      2. EZA      : Curve-to-Jagged Converter (Ubah kurva lengkung jadi segmen patah)")
  (princ "\n      3. EZTZ     : Arch Truss Web Generator (Isi rangka Warren, Pratt, Howe, Cross)")
  (princ "\n      4. EZH      : Advanced Hanger Generator (Vertical, Nielsen-Zigzag, Network Arch)")
  (princ "\n")
  (princ "\n  (B) 3D BRIDGE ERECTOR, ADVANCED DECK & SAP2000 DXF STUDIO (URUTAN KERJA 3D)")
  (princ "\n      1. EZ3D     : Multi-Arch 3D Erector (Berdirikan rangka 2D jadi kembar 3D)")
  (princ "\n      2. EZDG     : Advanced 3D Deck Grid (Offset, Faktor Stringer, Bracing & 3DFACE)")
  (princ "\n      3. EZB3D    : Multi-Bridge 3D Top Lateral Bracing (K-Truss, X, Diamond, Warren)")
  (princ "\n      4. EZSAP    : SAP2000 Smart Grid Studio (Sanitasi + Batch Export DXF)")
  (princ "\n      5. EZSAPQ   : Quick-Run EZSAP (Langsung jalan pakai konfigurasi terakhir)")
  (princ "\n      *  EZSAPHELP: Panduan lengkap matriks Kolom x Baris & Token Nama EZSAP")
  (princ "\n")
  (princ "\n  (C) SMART DRAFTING, LAYOUT & TEXT AUTOMATION")
  (princ "\n      * EZB       : Bulk Text Synchronizer (Sync teks antar-layout via posisi)")
  (princ "\n      * EZP       : Auto/Manual Page Numbering (Penomoran halaman etiket otomatis)")
  (princ "\n      * EZS       : Viewport Scale Injector (Injeksi skala 1:XX otomatis ke teks)")
  (princ "\n      * EZL       : Smart AutoLayout Loop (Generate layout + zoom viewport otomatis)")
  (princ "\n      * EZT       : Layout Title Synchronizer (Samakan judul gambar dengan nama Tab)")
  (princ "\n      * EZR       : Regex Find & Replace (Ganti teks dengan Regular Expression)")
  (princ "\n      * EZN       : Smart Increment Numbering (Penomoran berurutan teks/atribut blok)")
  (princ "\n      * EZF       : Cross-Layout Text Finder (Cari teks di semua layout + Auto-Zoom)")
  (princ "\n      * EZC       : Text Case Converter (UPPER, lower, Title Case, Sentence case)")
  (princ "\n      * EZVA      : Viewport Audit & Auto-Lock (Cek skala non-standar & kunci VP)")
  (princ "\n      * EZV       : Smart View Manager (Simpan/Jump Named View + Pick Teks)")
  (princ "\n      * EZVO      : UTM-Safe Zoom Object (Pengganti Z->O anti-mental di Civil 3D/UTM)")
  (princ "\n      * EZPLOT    : Smart Auto-Plot Studio (Single/Batch + Temp Defpoints Box -> JPG/PNG/PDF/WEBP)")
  (princ "\n")
  (princ "\n  (D) MACRO RECORDER & DEVELOPER HOT-RELOAD")
  (princ "\n      * MC / EZM  : Buka Menu Macro Recorder (Record / Stop / Play / Reset)")
  (princ "\n      * PMC       : Play Macro (Langsung jalankan rekaman macro pada objek terpilih)")
  (princ "\n      * RL/RELOAD : Hot-Reload manual file LISP ini tanpa restart AutoCAD")
  (princ "\n      * EZAR      : Toggle ON/OFF Auto-Reload Watcher (Otomatis reload saat di-save)")
  (princ "\n      * EZLICENSE : Status Lisensi, HWID & Aktivasi Pro")
  (princ "\n      * EZUPDATE  : Cek & Pasang Update Terbaru dari GitHub Releases")
  (princ "\n      * EZ/ERZYSH : Menu Utama Interaktif  |  EZHELP : Tampilkan panduan ini")
  (princ "\n===============================================================================\n")
  (princ)
)

(defun ez:RunMainMenu (ezDoc / docRoute catRoute) 
  (princ "\n--- ERZYSH MAIN MENU: Bridge3D = Jembatan 3D & SAP2000 | Bridge2D = Rangka 2D | Drafting = Layout & Teks | Help = Panduan ---")
  (initget "Drafting Bridge2D Bridge3D Help")
  (setq catRoute (getkword "\nPilih Kategori [Bridge3D/Bridge2D/Drafting/Help] <Bridge3D>: "))
  (if (not catRoute) (setq catRoute "Bridge3D"))

  (cond 
    ((= catRoute "Drafting")
     (princ "\n--- Fitur Drafting: Bulk(EZB) | Page(EZP) | Scale(EZS) | Layout(EZL) | Title(EZT) | Replace(EZR) | Increment(EZN) | Macro(MC) | Find(EZF) | Case(EZC) | Audit(EZVA) | View(EZV) | ZoomObj(EZVO) | Plot(EZPLOT) ---")
     (initget "Bulk Page Scale Layout Title Replace Increment Macro Find Case Audit View ZoomObj Plot")
     (setq docRoute (getkword "\nPilih Fitur Drafting [Bulk/Page/Scale/Layout/Title/Replace/Increment/Macro/Find/Case/Audit/View/ZoomObj/Plot]: "))
    )
    ((= catRoute "Bridge2D")
     (princ "\n--- Fitur Bridge 2D: ArchGen(EZAG) = Busur | Jagged(EZA) = Segmen Patah | TrussWeb(EZTZ) = Rangka | Hanger(EZH) = Kabel ---")
     (initget "Jagged ArchGen TrussWeb Hanger")
     (setq docRoute (getkword "\nPilih Fitur Bridge 2D [ArchGen/Jagged/TrussWeb/Hanger]: "))
    )
    ((= catRoute "Bridge3D")
     (princ "\n--- Fitur Bridge 3D: Arch3D(EZ3D) = Erector | DeckGrid(EZDG) = Lantai & 3DFACE | Brace3D(EZB3D) = Bracing Atas | SapPrep(EZSAP) = Studio DXF ---")
     (initget "Arch3D Brace3D DeckGrid SapPrep SapQuick SapHelp")
     (setq docRoute (getkword "\nPilih Fitur Bridge 3D [Arch3D/DeckGrid/Brace3D/SapPrep/SapQuick/SapHelp] <DeckGrid>: "))
     (if (not docRoute) (setq docRoute "DeckGrid"))
    )
    ((= catRoute "Help")
     (setq docRoute "Help")
    )
  )

  (if (and docRoute
           (or (= docRoute "Help")
               (= docRoute "SapHelp")
               (ez:EnsureLicense docRoute)))
    (cond 
      ((= docRoute "Bulk") (ez:RunBulk ezDoc))
      ((= docRoute "Page") (ez:RunPage ezDoc))
      ((= docRoute "Scale") (ez:RunScale ezDoc))
      ((= docRoute "Layout") (ez:RunLayout ezDoc))
      ((= docRoute "Title") (ez:RunTitle ezDoc))
      ((= docRoute "Replace") (ez:RunReplace ezDoc))
      ((= docRoute "Increment") (ez:RunIncrement ezDoc))
      ((= docRoute "Macro") (ez:RunMacroRecorder ezDoc))
      ((= docRoute "Find") (ez:RunCrossFind ezDoc))
      ((= docRoute "Case") (ez:RunCase ezDoc))
      ((= docRoute "Audit") (ez:RunVpAudit ezDoc))
      ((= docRoute "View") (ez:RunViewManager ezDoc))
      ((= docRoute "ZoomObj") (ez:RunSafeZoomObj ezDoc))
      ((= docRoute "Plot") (ez:RunSmartPlot ezDoc))
      ((= docRoute "Jagged") (ez:RunJagged ezDoc))
      ((= docRoute "ArchGen") (ez:RunArchGen ezDoc))
      ((= docRoute "TrussWeb") (ez:RunTrussWeb ezDoc))
      ((= docRoute "Hanger") (ez:RunHangers ezDoc))
      ((= docRoute "Arch3D") (ez:RunArch3D ezDoc))
      ((= docRoute "Brace3D") (ez:RunTopBracing3D ezDoc))
      ((= docRoute "DeckGrid") (ez:RunDeckGrid3D ezDoc))
      ((= docRoute "SapPrep") (ez:RunSapPrep3D ezDoc))
      ((= docRoute "SapQuick") (ez:RunSapPrepQuick ezDoc))
      ((= docRoute "SapHelp") (ez:ShowSapHelp))
      ((= docRoute "Help") (ez:ShowMainHelp))
    )
  )
)

(defun c:ERZYSH () (ez:RunProtected 'ez:RunMainMenu))

;; ==============================================================================
;; [ SECTION 9.1: DIRECT COMMAND ALIASES ]
;; ==============================================================================
(defun c:EZ () (c:ERZYSH))
(defun c:EZHELP () (ez:ShowMainHelp))
(defun c:EZB () (ez:RunProtected 'ez:RunBulk))
(defun c:EZP () (ez:RunProtected 'ez:RunPage))
(defun c:EZS () (ez:RunProtected 'ez:RunScale))
(defun c:EZL () (ez:RunProtected 'ez:RunLayout))
(defun c:EZT () (ez:RunProtected 'ez:RunTitle))
(defun c:EZR () (ez:RunProtected 'ez:RunReplace))
(defun c:EZN () (ez:RunProtected 'ez:RunIncrement))
(defun c:EZF () (ez:RunProtected 'ez:RunCrossFind))
(defun c:EZC () (ez:RunProtected 'ez:RunCase))
(defun c:EZVA () (ez:RunProtected 'ez:RunVpAudit))
(defun c:EZV () (ez:RunProtected 'ez:RunViewManager))
(defun c:EZVO () (ez:RunProtected 'ez:RunSafeZoomObj))
(defun c:EZPLOT () (ez:RunProtected 'ez:RunSmartPlot))

;; Arch Bridge & Structural Truss Aliases (2D & 3D)
(defun c:EZA () (ez:RunProtected 'ez:RunJagged))
(defun c:EZAG () (ez:RunProtected 'ez:RunArchGen))
(defun c:EZTZ () (ez:RunProtected 'ez:RunTrussWeb))
(defun c:EZH () (ez:RunProtected 'ez:RunHangers))
(defun c:EZ3D () (ez:RunProtected 'ez:RunArch3D))
(defun c:EZB3D () (ez:RunProtected 'ez:RunTopBracing3D))
(defun c:EZDG () (ez:RunProtected 'ez:RunDeckGrid3D))
(defun c:EZSAP () (ez:RunProtected 'ez:RunSapPrep3D))

;; Macro Aliases
(defun c:MC () (ez:RunProtected 'ez:RunMacroRecorder))
(defun c:EZM () (ez:RunProtected 'ez:RunMacroRecorder))
(defun c:PMC () (if (ez:EnsureLicense "PMC") (ez:PlayMacro)) (princ))

;; ==============================================================================
;; [ SECTION 9.2: HOT-RELOAD & AUTO-WATCHER ENGINE ]
;; ==============================================================================

(or *ez:fileName* (setq *ez:fileName* "ERZYSH4.lsp"))
(or *ez:autoReload* (setq *ez:autoReload* T))

(if (not *ez:lspPath*) 
  (setq *ez:lspPath* (cond 
                       ((findfile *ez:fileName*))
                       ((findfile "ERZYSH4.lsp"))
                       ((findfile "ERZYSH3.lsp"))
                       ((findfile "ERZYSH2.lsp"))
                     )
  )
)

(defun ez:GetFileStamp (path) 
  (if (and path (findfile path)) 
    (strcat (vl-prin1-to-string (vl-file-systime path)) 
            "_"
            (itoa (vl-file-size path))
    )
    nil
  )
)

(or *ez:lastStamp* (setq *ez:lastStamp* (ez:GetFileStamp *ez:lspPath*)))

(defun ez:ReloadLsp (/ path) 
  (setq path (cond 
               ((and *ez:lspPath* (findfile *ez:lspPath*)) *ez:lspPath*)
               ((findfile *ez:fileName*))
               ((findfile "ERZYSH4.lsp"))
               ((findfile "ERZYSH3.lsp"))
               ((findfile "ERZYSH2.lsp"))
             )
  )
  (if (not path) 
    (setq path (getfiled "Pilih File LISP untuk di-track (Hanya 1x Setup)" 
                         *ez:fileName*
                         "lsp"
                         0
               )
    )
  )
  (if path 
    (progn 
      (setq *ez:lspPath*   path
            *ez:fileName*  (strcat (vl-filename-base path) ".lsp")
            *ez:lastStamp* (ez:GetFileStamp path)
      )
      (load path)
      (if ez:RefreshRibbonFromLisp
        (vl-catch-all-apply 'ez:RefreshRibbonFromLisp (list path))
      )
      (ez:Log (strcat "HOT-RELOAD SUKSES: " *ez:fileName*) "S")
    )
    (ez:Log "File LISP tidak ditemukan!" "E")
  )
  (princ)
)

(defun c:RL () (ez:ReloadLsp))
(defun c:RELOAD () (ez:ReloadLsp))

(defun c:EZAR () 
  (setq *ez:autoReload* (not *ez:autoReload*))
  (ez:Log 
    (strcat "Auto-Reload File Watcher: " 
            (if *ez:autoReload* "ACTIVE (ON)" "DISABLED (OFF)")
    )
    "H"
  )
  (princ)
)

;; ==============================================================================
;; [ SECTION 10: REACTOR SETUP & INITIALIZATION BANNER ]
;; ==============================================================================
(if (not *Erz_Macro_Reactor*) 
  (setq *Erz_Macro_Reactor* (vlr-command-reactor nil 
                                                 '((:vlr-commandWillStart . ez:MacroCommandCallback))
                            )
  )
)
(princ "\n=========================================================================")
(princ "\n  ERZYSH TOOLKIT v4.0 TURBO LOADED — Type EZ, ERZYSH, or EZHELP to start")
(princ "\n  Bridge 2D : EZAG (Arch) | EZA (Jagged) | EZTZ (Truss) | EZH (Hangers)")
(princ "\n  Bridge 3D : EZ3D (Erect) | EZDG (Deck+3DFace) | EZB3D (Brace) | EZSAP")
(princ "\n  Drafting  : EZB EZP EZS EZL EZT EZR EZN EZF EZC EZVA EZV EZVO EZPLOT | Macro: MC PMC")
(princ "\n  DevTools  : RL / RELOAD (Hot-Reload) | EZAR (Auto-Reload Watcher) | EZLICENSE | EZUPDATE")
(princ "\n=========================================================================")
(princ)
