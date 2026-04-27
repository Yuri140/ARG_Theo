@echo off
chcp 65001 >nul
setlocal EnableDelayedExpansion
title INICIALIZANDO...
color 0A

:: ============================
:: ARG - THEO MORETTI / MCR
:: ============================

:: Coordenadas finais (EDITAR SE NECESSÁRIO)
set "FINAL_LAT=-23.560418"
set "FINAL_LONG=-46.634676"

:: Variáveis de controle
set "SCORE=0"
set "TOTAL_PUZZLES=6"

:: Limpa tela e inicia
cls
timeout /t 1 /nobreak >nul

:: ============================
:: SEQUÊNCIA INICIAL - AMEAÇA
:: ============================
title CONEXÃO ESTABELECIDA
color 0C
echo.
echo  ███████████████████████████████████████████████
echo  █                                             █
echo  █  SESSÃO ANÔNIMA INICIADA                    █
echo  █  RASTREAMENTO: ATIVO                        █
echo  █  LOCALIZAÇÃO: SÃO PAULO, SP                 █
echo  █                                             █
echo  ███████████████████████████████████████████████
echo.
timeout /t 2 /nobreak >nul

color 0E
echo  [SISTEMA] Identificando usuário...
timeout /t 1 /nobreak >nul
echo  [SISTEMA] Perfil detectado: MCR (Melodia Constante Ritualística)
timeout /t 2 /nobreak >nul
echo  [SISTEMA] Nome real: THEO MORETTI
timeout /t 2 /nobreak >nul
echo.
color 0C
echo  [ALERTA] NÓS SABEMOS O QUE VOCÊ FAZ.
timeout /t 2 /nobreak >nul
echo.

:: MessageBox - AMEAÇA
powershell -WindowStyle Hidden -Command "Add-Type -AssemblyName System.Windows.Forms; $form = New-Object System.Windows.Forms.Form; $form.TopMost = $true; $form.WindowState = 'Minimized'; $form.ShowInTaskbar = $false; [System.Windows.Forms.MessageBox]::Show($form, 'Nós observamos suas postagens. Os rituais. As músicas. O sangue digital que você espalha. Você acha que está seguro no anonimato?', '[ORGANIZAÇÃO DESCONHECIDA]', 'OK', 'Warning') | Out-Null; $form.Dispose()"
timeout /t 1 /nobreak >nul

cls
color 0A
echo.
echo  ╔══════════════════════════════════════════════════╗
echo  ║  A banda ABRASURA deixou cicatrizes.             ║
echo  ║  A morte de LEAH CARVALHO não foi esquecida.     ║
echo  ║  O incêndio apagou corpos, mas não a verdade.    ║
echo  ║                                                  ║
echo  ║  Você tem informações que precisamos.            ║
echo  ║  E nós temos informações que VOCÊ precisa.       ║
echo  ╚══════════════════════════════════════════════════╝
echo.
timeout /t 4 /nobreak >nul

echo.
color 0E
echo  [ORGANIZAÇÃO] Resolva os enigmas.
echo  [ORGANIZAÇÃO] Prove que merece saber mais.
echo  [ORGANIZAÇÃO] No final, você receberá um local.
echo.
timeout /t 3 /nobreak >nul
echo  [ORGANIZAÇÃO] Venha sozinho.
echo  [ORGANIZAÇÃO] Não traga câmeras.
echo  [ORGANIZAÇÃO] Não chegue atrasado.
echo.
timeout /t 3 /nobreak >nul

pause
cls

:: ============================
:: PUZZLE 1 - IDADE NA FORMAÇÃO
:: ============================
:PUZZLE1
title ENIGMA 1/6 - O INÍCIO
color 0B
cls
echo.
echo  ═══════════════════════════════════════════════════
echo   ENIGMA 1: O NÚMERO QUE DEFINE O COMEÇO
echo  ═══════════════════════════════════════════════════
echo.
echo  Cinco vozes se uniram para criar algo novo.
echo  Um pacto musical. Uma banda nasceu.
echo.
echo  Quantos ciclos solares você havia completado
echo  quando ABRASURA foi formada?
echo.
echo  Responda apenas o NÚMERO.
echo.
set /p "RESPOSTA1=> "

if "%RESPOSTA1%"=="15" (
    color 0A
    echo.
    echo  [✓] 15. Ainda inocente. Ainda puro. Antes do sangue.
    set /a SCORE+=1
    timeout /t 2 /nobreak >nul
    
    :: Abre Notepad com mensagem estranha
    echo Cinco pessoas entraram naquela casa. > "%TEMP%\memoria.txt"
    echo Uma virou monstro. Uma foi massacrada. >> "%TEMP%\memoria.txt"
    echo Três saíram andando. >> "%TEMP%\memoria.txt"
    echo. >> "%TEMP%\memoria.txt"
    echo Mas apenas um carrega o peso do que viu. >> "%TEMP%\memoria.txt"
    echo Você, Theo. >> "%TEMP%\memoria.txt"
    start notepad "%TEMP%\memoria.txt"
    timeout /t 3 /nobreak >nul
    
    goto PUZZLE2
) else (
    color 0C
    echo.
    echo  [✗] INCORRETO. Pense no momento. A primeira reunião da banda.
    timeout /t 3 /nobreak >nul
    goto PUZZLE1
)

:: ============================
:: PUZZLE 2 - TABLATURA COMPLEXA
:: ============================
:PUZZLE2
cls
title ENIGMA 2/6 - FREQUÊNCIAS
color 0D
echo.
echo  ═══════════════════════════════════════════════════
echo   ENIGMA 2: A LINGUAGEM DO BAIXISTA
echo  ═══════════════════════════════════════════════════
echo.
echo  Viktor Lemos tocava com afinações não-convencionais.
echo  Você estudou cada técnica dele.
echo.
echo  Afinação: C - F - A♯ - D♯
echo  (da corda mais grave para a mais aguda)
echo.
echo  Leia a tablatura:
echo.
echo  D♯│--------1---------------------│
echo  A♯│------------------------4-----│
echo  F │--------------4---------------│
echo  C │--2---------------------------│
echo.
echo  Identifique as 4 notas tocadas em sequência.
echo  Forme a palavra com as letras correspondentes.
echo.
set /p "RESPOSTA2=> "

if /I "!RESPOSTA2!"=="DEAD" (
    color 0A
    echo.
    echo  [✓] DEAD. Leah está morta. Hyago também... de certa forma.
    set /a SCORE+=1
    timeout /t 2 /nobreak >nul
    call :PUZZLE2_JUMPSCARE
    goto INTERLUDE1
) else (
    color 0C
    echo.
    echo  [✗] INCORRETO. Calcule cada nota baseado na afinação.
    timeout /t 3 /nobreak >nul
    goto PUZZLE2
)

:PUZZLE2_JUMPSCARE
:: Cria imagem BMP real com PowerShell para o Paint
powershell -WindowStyle Hidden -Command "Add-Type -AssemblyName System.Drawing; $bmp = New-Object System.Drawing.Bitmap(800, 600); $g = [System.Drawing.Graphics]::FromImage($bmp); $g.Clear([System.Drawing.Color]::Black); $font = New-Object System.Drawing.Font('Courier New', 32, [System.Drawing.FontStyle]::Bold); $brush = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::Red); $g.DrawString('NOS VEMOS VOCE', $font, $brush, 150, 200); $g.DrawString('THEO MORETTI', $font, $brush, 200, 260); $g.DrawString('MCR', $font, $brush, 350, 320); $g.Dispose(); $bmp.Save('%TEMP%\\warning.bmp'); $bmp.Dispose()"

:: Abre Paint com a imagem
start mspaint "%TEMP%\warning.bmp"
timeout /t 1 /nobreak >nul

:: MessageBox
powershell -WindowStyle Hidden -Command "Add-Type -AssemblyName System.Windows.Forms; $form = New-Object System.Windows.Forms.Form; $form.TopMost = $true; $form.WindowState = 'Minimized'; $form.ShowInTaskbar = $false; [System.Windows.Forms.MessageBox]::Show($form, 'Leah. Morta. Hyago. Transformado. Voce sobreviveu. Por que?', 'NOS SABEMOS', 'OK', 'Error') | Out-Null; $form.Dispose()"
exit /b

:: ============================
:: INTERLÚDIO - PERTURBAÇÃO
:: ============================
:INTERLUDE1
cls
color 0C
echo.
echo  [SISTEMA] Acessando arquivos...
timeout /t 1 /nobreak >nul
echo  [SISTEMA] Histórico de navegação: DEEP WEB
timeout /t 1 /nobreak >nul
echo  [SISTEMA] Últimos uploads: VÍDEOS RITUALÍSTICOS
timeout /t 1 /nobreak >nul
echo.
echo  Você realmente acha que o anonimato existe?
timeout /t 2 /nobreak >nul

:: Abre site aleatório
::@REM start "" "https://www.creepypasta.com"
timeout /t 2 /nobreak >nul

cls
goto PUZZLE3

:: ============================
:: PUZZLE 3 - ANAGRAMA ABRASURA
:: ============================
:PUZZLE3
title ENIGMA 3/6 - A MARCA
color 0E
cls
echo.
echo  ═══════════════════════════════════════════════════
echo   ENIGMA 3: O NOME QUE CARREGA O FIM
echo  ═══════════════════════════════════════════════════
echo.
echo  ABRASURA
echo.
echo  Encontre uma palavra escondida nestas letras.
echo  O verbo do que aconteceu naquela noite.
echo.
set /p "RESPOSTA3=> "

if /I "%RESPOSTA3%"=="RASURA" (
    color 0A
    echo.
    echo  [✓] RASURA. Tentaram apagar. Mas nós guardamos tudo.
    set /a SCORE+=1
    timeout /t 2 /nobreak >nul
    goto PUZZLE4
) else if /I "%RESPOSTA3%"=="ABRASAR" (
    color 0A
    echo.
    echo  [✓] ABRASAR. Queimar. Consumir. O fogo não esquece.
    set /a SCORE+=1
    timeout /t 2 /nobreak >nul
    goto PUZZLE4
) else (
    color 0C
    echo.
    echo  [✗] INCORRETO. Pense no destino final da casa abandonada.
    timeout /t 3 /nobreak >nul
    goto PUZZLE3
)

:: ============================
:: PUZZLE 4 - INSTRUMENTOS (SEQUENCIAL)
:: ============================
:PUZZLE4
cls
title ENIGMA 4/6 - OS INSTRUMENTOS
color 0C
echo.
echo  ═══════════════════════════════════════════════════
echo   ENIGMA 4: CADA UM TINHA SUA VOZ
echo  ═══════════════════════════════════════════════════
echo.
echo  Cinco pessoas. Cinco papéis na orquestra da morte.
echo  Identifique o instrumento de cada membro.
echo.
echo  Responda um por vez.
echo.
pause
cls

:: LEAH
:PUZZLE4_LEAH
color 0B
cls
echo.
echo  ═══════════════════════════════════════════════════
echo   LEAH CARVALHO
echo  ═══════════════════════════════════════════════════
echo.
echo  "Pode chamar só de Lê, mesmo, todo mundo chama."
echo.
echo  Qual era o instrumento dela?
echo.
set /p "INST_LEAH=> "

if /I "%INST_LEAH%"=="guitarra" (
    color 0A
    echo.
    echo  [✓] GUITARRA. Correto.
    timeout /t 1 /nobreak >nul
    goto PUZZLE4_HYAGO
) else if /I "%INST_LEAH%"=="guitar" (
    color 0A
    echo.
    echo  [✓] GUITARRA. Correto.
    timeout /t 1 /nobreak >nul
    goto PUZZLE4_HYAGO
) else (
    color 0C
    echo.
    echo  [✗] INCORRETO.
    timeout /t 2 /nobreak >nul
    goto PUZZLE4_LEAH
)

:: HYAGO
:PUZZLE4_HYAGO
cls
echo.
echo  ═══════════════════════════════════════════════════
echo   HYAGO BRUM
echo  ═══════════════════════════════════════════════════
echo.
echo  A garagem era dele.
echo  O fundamento que sustentava tudo.
echo.
echo  Qual era o instrumento dele?
echo.
set /p "INST_HYAGO=> "

if /I "%INST_HYAGO%"=="bateria" (
    color 0A
    echo.
    echo  [✓] BATERIA. Correto.
    timeout /t 1 /nobreak >nul
    goto PUZZLE4_THEO
) else if /I "%INST_HYAGO%"=="drums" (
    color 0A
    echo.
    echo  [✓] BATERIA. Correto.
    timeout /t 1 /nobreak >nul
    goto PUZZLE4_THEO
) else (
    color 0C
    echo.
    echo  [✗] INCORRETO.
    timeout /t 2 /nobreak >nul
    goto PUZZLE4_HYAGO
)

:: THEO - JUMPSCARE
:PUZZLE4_THEO
cls
color 04
echo.
echo  ═══════════════════════════════════════════════════
echo   THEO MORETTI
echo  ═══════════════════════════════════════════════════
echo.
timeout /t 1 /nobreak >nul

:: JUMPSCARE - mensagem sem input
echo.
echo.
color 0C
echo             ██╗   ██╗ ██████╗  ██████╗███████╗
echo             ██║   ██║██╔═══██╗██╔════╝██╔════╝
echo             ██║   ██║██║   ██║██║     █████╗  
echo             ╚██╗ ██╔╝██║   ██║██║     ██╔══╝  
echo              ╚████╔╝ ╚██████╔╝╚██████╗███████╗
echo               ╚═══╝   ╚═════╝  ╚═════╝╚══════╝
echo.
echo          ███╗   ██╗ █████╗  ██████╗     ███████╗
echo          ████╗  ██║██╔══██╗██╔═══██╗    ██╔════╝
echo          ██╔██╗ ██║███████║██║   ██║    █████╗  
echo          ██║╚██╗██║██╔══██║██║   ██║    ██╔══╝  
echo          ██║ ╚████║██║  ██║╚██████╔╝    ███████╗
echo          ╚═╝  ╚═══╝╚═╝  ╚═╝ ╚═════╝     ╚══════╝
echo.
echo              ███╗   ███╗ █████╗ ██╗███████╗
echo              ████╗ ████║██╔══██╗██║██╔════╝
echo              ██╔████╔██║███████║██║███████╗
echo              ██║╚██╔╝██║██╔══██║██║╚════██║
echo              ██║ ╚═╝ ██║██║  ██║██║███████║
echo              ╚═╝     ╚═╝╚═╝  ╚═╝╚═╝╚══════╝
echo.
echo                 ██████╗     ███╗   ███╗███████╗███████╗███╗   ███╗ ██████╗ 
echo                ██╔═══██╗    ████╗ ████║██╔════╝██╔════╝████╗ ████║██╔═══██╗
echo                ██║   ██║    ██╔████╔██║█████╗  ███████╗██╔████╔██║██║   ██║
echo                ██║   ██║    ██║╚██╔╝██║██╔══╝  ╚════██║██║╚██╔╝██║██║   ██║
echo                ╚██████╔╝    ██║ ╚═╝ ██║███████╗███████║██║ ╚═╝ ██║╚██████╔╝
echo                 ╚═════╝     ╚═╝     ╚═╝╚══════╝╚══════╝╚═╝     ╚═╝ ╚═════╝ 
echo.
echo.
timeout /t 3 /nobreak >nul

::@REM powershell -WindowStyle Hidden -Command "Add-Type -AssemblyName System.Windows.Forms; $form = New-Object System.Windows.Forms.Form; $form.TopMost = $true; $form.WindowState = 'Minimized'; $form.ShowInTaskbar = $false; [System.Windows.Forms.MessageBox]::Show($form, 'VOCÊ NÃO É MAIS O MESMO', 'THEO MORETTI', 'OK', 'Error') | Out-Null; $form.Dispose()"

timeout /t 2 /nobreak >nul
goto PUZZLE4_ITALO

:: ÍTALO
:PUZZLE4_ITALO
cls
echo.
echo  ═══════════════════════════════════════════════════
echo   ÍTALO FOXX
echo  ═══════════════════════════════════════════════════
echo.
echo  O mais chamativo. Cabelo vermelho. Presença de palco.
echo  A mensagem da banda vinha dele.
echo.
echo  Qual era o instrumento dele?
echo.
set /p "INST_ITALO=> "

if /I "%INST_ITALO%"=="vocal" (
    color 0A
    echo.
    echo  [✓] VOCAL. Correto.
    timeout /t 1 /nobreak >nul
    goto PUZZLE4_ELLEN
) else if /I "%INST_ITALO%"=="voz" (
    color 0A
    echo.
    echo  [✓] VOCAL. Correto.
    timeout /t 1 /nobreak >nul
    goto PUZZLE4_ELLEN
) else if /I "%INST_ITALO%"=="microfone" (
    color 0A
    echo.
    echo  [✓] VOCAL. Correto.
    timeout /t 1 /nobreak >nul
    goto PUZZLE4_ELLEN
) else (
    color 0C
    echo.
    echo  [✗] INCORRETO.
    timeout /t 2 /nobreak >nul
    goto PUZZLE4_ITALO
)

:: ELLEN
:PUZZLE4_ELLEN
cls
color 08
echo.
echo  ═══════════════════════════════════════════════════
echo   ELLEN
echo  ═══════════════════════════════════════════════════
echo.
echo  Sempre no celular. Distante. Observando tudo.
echo  Registrava cada momento.
echo.
echo  Qual era o papel dela na banda?
echo.
set /p "INST_ELLEN=> "

if /I "%INST_ELLEN%"=="nenhum" (
    color 0A
    echo.
    echo  [✓] NENHUM. Ela apenas... filmava.
    set /a SCORE+=1
    timeout /t 2 /nobreak >nul
    goto INTERLUDE2
) else if /I "%INST_ELLEN%"=="camera" (
    color 0A
    echo.
    echo  [✓] Sim. Ela filmava. Sempre filmando.
    set /a SCORE+=1
    timeout /t 2 /nobreak >nul
    goto INTERLUDE2
) else if /I "%INST_ELLEN%"=="câmera" (
    color 0A
    echo.
    echo  [✓] Sim. Ela filmava. Sempre filmando.
    set /a SCORE+=1
    timeout /t 2 /nobreak >nul
    goto INTERLUDE2
) else if /I "%INST_ELLEN%"=="filmagem" (
    color 0A
    echo.
    echo  [✓] Sim. Ela filmava. Sempre filmando.
    set /a SCORE+=1
    timeout /t 2 /nobreak >nul
    goto INTERLUDE2
) else (
    color 0C
    echo.
    echo  [✗] INCORRETO. Ela não tocava nada...
    timeout /t 2 /nobreak >nul
    goto PUZZLE4_ELLEN
)

:: ============================
:: INTERLÚDIO 2 - TENSÃO MÁXIMA
:: ============================
:INTERLUDE2
:: Captura IP real da máquina
for /f "tokens=2 delims=:" %%a in ('ipconfig ^| findstr /C:"IPv4"') do set "USER_IP=%%a"
set "USER_IP=%USER_IP: =%"

cls
color 04
title [ALERTA DE SISTEMA]
echo.
echo  ██████████████████████████████████████████████████
echo  █ ATENÇÃO                                        █
echo  █ Você está sendo rastreado em tempo real.       █
echo  █ Seu IP: %USER_IP%                          █
echo  ██████████████████████████████████████████████████
echo.
timeout /t 3 /nobreak >nul

echo  Não tente fechar este programa.
timeout /t 2 /nobreak >nul
echo  Não tente desligar o computador.
timeout /t 2 /nobreak >nul

pause
cls
goto PUZZLE5

:: ============================
:: PUZZLE 5 - HYAGO PARTE 1 (PIERCING)
:: ============================
:PUZZLE5
title ENIGMA 5/6 - VOCÊ SE LEMBRA?
color 0F
cls
echo.
echo  ═══════════════════════════════════════════════════
echo   ENIGMA 5: O ROSTO QUE MUDOU PARA SEMPRE
echo  ═══════════════════════════════════════════════════
echo.
echo  Hyago Brum.
echo.
echo  Antes da transformação.
echo  Antes do sangue.
echo  Antes da pele se rasgar.
echo.
echo  Ele tinha um piercing. Onde?
echo.
set /p "RESPOSTA5A=> "

if not defined RESPOSTA5A set "RESPOSTA5A=INVALIDO"

if /I "%RESPOSTA5A%"=="septo" goto PUZZLE5_PARTE2
if /I "%RESPOSTA5A%"=="nariz" goto PUZZLE5_PARTE2

:: Resposta errada
color 0C
echo.
echo  [✗] INCORRETO. Pense bem...
timeout /t 3 /nobreak >nul
goto PUZZLE5

:: ============================
:: PUZZLE 5 - HYAGO PARTE 2 (OLHO)
:: ============================
:PUZZLE5_PARTE2
cls
color 04
echo.
echo  ═══════════════════════════════════════════════════
echo   VOCÊ SE LEMBRA???
echo  ═══════════════════════════════════════════════════
echo.
timeout /t 1 /nobreak >nul
echo  E OS OLHOS DELE?
echo.
timeout /t 1 /nobreak >nul
echo  VOCÊ AINDA SE LEMBRA DA COR???
echo.
echo  QUE COR ERAM OS OLHOS DE HYAGO???
echo.
set /p "RESPOSTA5B=> "

if not defined RESPOSTA5B set "RESPOSTA5B=INVALIDO"

if /I "%RESPOSTA5B%"=="verde" goto PUZZLE5_CORRETO
if /I "%RESPOSTA5B%"=="verdes" goto PUZZLE5_CORRETO

:: Resposta errada
color 0C
echo.
echo  [✗] INCORRETO.
timeout /t 3 /nobreak >nul
goto PUZZLE5

:PUZZLE5_CORRETO
color 0C
echo.
echo  [✓] VERDE. SIM.
echo.
timeout /t 2 /nobreak >nul
echo.
echo  ENTÃO VOCÊ AINDA SE LEMBRA DO ROSTO DELE???
echo.
timeout /t 2 /nobreak >nul
set /a SCORE+=1

:: JUMPSCARE - Baixa e abre imagem do Hyago transformado
echo.
echo  [SISTEMA] Processando memória visual...
timeout /t 1 /nobreak >nul

:: === CONFIGURAÇÃO: URL da imagem do Hyago (EDITAR AQUI SE NECESSÁRIO) ===
set "HYAGO_IMAGE_URL=https://i.imgur.com/PCiKbW4.png"
:: ========================================================================

:: Baixa a imagem silenciosamente para %TEMP%
powershell -WindowStyle Hidden -Command "(New-Object Net.WebClient).DownloadFile('%HYAGO_IMAGE_URL%', '%TEMP%\hyago_transformed.jpg')" 2>nul

timeout /t 1 /nobreak >nul

:: Abre a imagem e força para primeiro plano usando PowerShell
powershell -WindowStyle Hidden -Command "$p = Start-Process '%TEMP%\hyago_transformed.jpg' -PassThru; Start-Sleep -Milliseconds 500; Add-Type -TypeDefinition 'using System; using System.Runtime.InteropServices; public class Win32 { [DllImport(\"user32.dll\")] public static extern bool SetForegroundWindow(IntPtr hWnd); }'; [Win32]::SetForegroundWindow($p.MainWindowHandle)"

timeout /t 3 /nobreak >nul

:: MessageBox assustadora (aparece depois da imagem estar visível)
powershell -WindowStyle Hidden -Command "Add-Type -AssemblyName System.Windows.Forms; $form = New-Object System.Windows.Forms.Form; $form.TopMost = $true; $form.WindowState = 'Minimized'; $form.ShowInTaskbar = $false; [System.Windows.Forms.MessageBox]::Show($form, 'ELE AINDA ESTÁ LÁ. NA CASA. ESPERANDO.', 'HYAGO BRUM', 'OK', 'Error') | Out-Null; $form.Dispose()"

timeout /t 1 /nobreak >nul
goto INTERLUDE3

:: ============================
:: INTERLÚDIO 3 - ÚLTIMO ENIGMA
:: ============================
:INTERLUDE3
cls
color 0C
echo.
echo  ═══════════════════════════════════════════════════
echo.
echo  Você viu o rosto dele.
echo  Você se lembra agora.
echo.
timeout /t 2 /nobreak >nul
echo  Falta apenas um enigma.
echo.
timeout /t 2 /nobreak >nul
echo  Depois disso, você terá o que procura.
echo.
echo  ═══════════════════════════════════════════════════
echo.
timeout /t 3 /nobreak >nul
pause
goto PUZZLE6

:: ============================
:: PUZZLE 6 - REFLEXÃO EXISTENCIAL
:: ============================
:PUZZLE6
cls
title ENIGMA 6/6 - A VERDADE
color 04
echo.
echo  ═══════════════════════════════════════════════════
echo   ENIGMA 6: O QUE VOCÊ CARREGA
echo  ═══════════════════════════════════════════════════
echo.
timeout /t 1 /nobreak >nul
color 0C
echo.
echo  Leah morreu no incêndio.
timeout /t 2 /nobreak >nul
echo  Hyago... se transformou em algo irreconhecível.
timeout /t 2 /nobreak >nul
echo  Italo perdeu a sanidade.
timeout /t 2 /nobreak >nul
echo.
echo  Ellen filmou tudo e desapareceu.
timeout /t 2 /nobreak >nul
echo.
color 0E
echo  E você, Theo Moretti...
timeout /t 2 /nobreak >nul
echo  Você sobreviveu.
timeout /t 3 /nobreak >nul
echo.
color 04
echo.
echo  ═══════════════════════════════════════════════════
echo.
echo  POR QUE VOCÊ ACHA QUE MERECE ESTAR VIVO?
echo.
echo  ═══════════════════════════════════════════════════
echo.
set /p "RESPOSTA6=> "

:: Valida apenas se tem pelo menos 5 caracteres
set "RESP_LEN=0"
if defined RESPOSTA6 (
    set "RESP_LEN=!RESPOSTA6!"
    set "RESP_LEN=!RESP_LEN:~4,1!"
)

if defined RESP_LEN (
    color 08
    echo.
    timeout /t 2 /nobreak >nul
    echo  ...
    timeout /t 2 /nobreak >nul
    echo.
    color 0A
    echo  [RESPOSTA REGISTRADA]
    echo.
    echo  Nós ouvimos você, Theo.
    set /a SCORE+=1
    timeout /t 3 /nobreak >nul
    goto FINAL_REVEAL
) else (
    color 0C
    echo.
    echo  [ERRO] Você precisa responder. Não fuja da pergunta.
    timeout /t 3 /nobreak >nul
    goto PUZZLE6
)

:: ============================
:: REVELAÇÃO FINAL
:: ============================
:FINAL_REVEAL
cls
color 0A
title ACESSO CONCEDIDO
echo.
echo  ═══════════════════════════════════════════════════
echo   PONTUAÇÃO FINAL: %SCORE%/%TOTAL_PUZZLES%
echo  ═══════════════════════════════════════════════════
echo.
timeout /t 2 /nobreak >nul

if %SCORE%==%TOTAL_PUZZLES% (
    color 0B
    echo.
    echo  Você provou seu valor, Theo Moretti.
    echo.
    timeout /t 2 /nobreak >nul
    echo  Ou devo chamar... MCR?
    echo.
    timeout /t 3 /nobreak >nul
    
    cls
    color 0E
    echo.
    echo  ╔═══════════════════════════════════════════════════════╗
    echo  ║                                                       ║
    echo  ║  Nós somos uma organização que estuda o paranormal.   ║
    echo  ║  Seus vídeos chamaram nossa atenção.                  ║
    echo  ║                                                       ║
    echo  ║  O ritual que matou seus amigos...                    ║
    echo  ║  ...não foi um acidente.                              ║
    echo  ║                                                       ║
    echo  ║  Ellen sabia exatamente o que estava fazendo.         ║
    echo  ║  E ela não trabalha sozinha.                          ║
    echo  ║                                                       ║
    echo  ║  Você quer respostas?                                 ║
    echo  ║  Você quer vingança?                                  ║
    echo  ║  Você quer entender o que realmente aconteceu?        ║
    echo  ║                                                       ║
    echo  ║  Então venha até nós.                                 ║
    echo  ║                                                       ║
    echo  ╚═══════════════════════════════════════════════════════╝
    echo.
    timeout /t 6 /nobreak >nul
    
    :: MessageBox dramática final
    powershell -WindowStyle Hidden -Command "Add-Type -AssemblyName System.Windows.Forms; $form = New-Object System.Windows.Forms.Form; $form.TopMost = $true; $form.WindowState = 'Minimized'; $form.ShowInTaskbar = $false; [System.Windows.Forms.MessageBox]::Show($form, 'O local está prestes a ser revelado. Memorize as coordenadas. Esta janela se autodestruirá em 60 segundos.', '[ORGANIZAÇÃO] - ACESSO CONCEDIDO', 'OK', 'Warning') | Out-Null; $form.Dispose()"
    
    cls
    color 0C
    echo.
    echo  ═══════════════════════════════════════════════════════
    echo   LOCAL DE ENCONTRO
    echo  ═══════════════════════════════════════════════════════
    echo.
    echo.
    echo   Coordenadas:
    echo   %FINAL_LAT%, %FINAL_LONG%
    echo.
    echo  ═══════════════════════════════════════════════════════
    echo.
    echo   Instruções:
    echo   - Venha sozinho
    echo   - Não traga dispositivos eletrônicos
    echo.
    echo   Se você não aparecer, nós iremos até você.
    echo.
    echo  ═══════════════════════════════════════════════════════
    echo.
    echo.
    timeout /t 3 /nobreak >nul
    
    :: Abre Google Maps AUTOMATICAMENTE
    echo  [SISTEMA] Abrindo localização em 3 segundos...
    timeout /t 3 /nobreak >nul
    start "" "https://www.google.com/maps/search/?api=1&query=%FINAL_LAT%,%FINAL_LONG%"
    echo.
    echo  [SISTEMA] Google Maps aberto. Memorize as coordenadas.
    timeout /t 2 /nobreak >nul
    
) else (
    echo  Você falhou. A sessão será encerrada.
    timeout /t 3 /nobreak >nul
    exit
)

cls
color 0A
echo.
echo  ═══════════════════════════════════════════════════════
echo.
echo   Esta sessão será encerrada em 10 segundos.
echo.
echo   Não tente nos procurar.
echo   Nós já sabemos onde você está.
echo.
echo   Até breve, Theo.
echo.
echo  ═══════════════════════════════════════════════════════
echo.

:: Cleanup temporário
del "%TEMP%\memoria.txt" 2>nul
del "%TEMP%\warning.bmp" 2>nul
del "%TEMP%\hyago_transformed.jpg" 2>nul

:: Contagem regressiva dramática
for /l %%i in (10,-1,1) do (
    echo  [%%i]
    timeout /t 1 /nobreak >nul
)

cls
color 0C
echo.
echo.
echo                    ██████╗ ██╗   ██╗███████╗
echo                    ██╔══██╗╚██╗ ██╔╝██╔════╝
echo                    ██████╔╝ ╚████╔╝ █████╗  
echo                    ██╔══██╗  ╚██╔╝  ██╔══╝  
echo                    ██████╔╝   ██║   ███████╗
echo                    ╚═════╝    ╚═╝   ╚══════╝
echo.
echo.
timeout /t 3 /nobreak >nul

:: Auto-destruição: deleta o próprio arquivo .bat ao encerrar
 (start /b cmd /c del "%~f0" & exit)

exit
