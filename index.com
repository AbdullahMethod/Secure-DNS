
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Secure DNS Over HTTPS Configuration</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Courier New', monospace;
        }
        
        body {
            background-color: #000;
            color: #0f0;
            overflow-x: hidden;
            line-height: 1.6;
        }
        
        .matrix-bg {
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            z-index: -1;
            opacity: 0.3;
        }
        
        .container {
            max-width: 1200px;
            margin: 0 auto;
            padding: 20px;
            position: relative;
            z-index: 1;
        }
        
        header {
            text-align: center;
            padding: 40px 0;
            border-bottom: 1px solid #0f0;
            margin-bottom: 40px;
            position: relative;
        }
        
        h1 {
            font-size: 3rem;
            text-transform: uppercase;
            letter-spacing: 4px;
            margin-bottom: 20px;
            text-shadow: 0 0 10px #0f0;
            animation: glow 2s infinite alternate;
        }
        
        .subtitle {
            font-size: 1.2rem;
            color: #0a0;
        }
        
        .content {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 40px;
            margin-bottom: 40px;
        }
        
        .doh-servers, .instructions {
            background: rgba(0, 20, 0, 0.7);
            padding: 30px;
            border-radius: 5px;
            border: 1px solid #0f0;
            box-shadow: 0 0 15px rgba(0, 255, 0, 0.3);
        }
        
        h2 {
            font-size: 1.8rem;
            margin-bottom: 20px;
            color: #0f0;
            text-shadow: 0 0 5px #0f0;
        }
        
        .server {
            margin-bottom: 20px;
            padding: 15px;
            background: rgba(0, 30, 0, 0.5);
            border-left: 3px solid #0f0;
            transition: all 0.3s;
        }
        
        .server:hover {
            background: rgba(0, 40, 0, 0.7);
            transform: translateX(5px);
        }
        
        .server h3 {
            color: #0f0;
            margin-bottom: 10px;
        }
        
        .server p {
            font-family: monospace;
            background: #000;
            padding: 8px;
            border-radius: 3px;
            border: 1px solid #0a0;
        }
        
        .download-section {
            text-align: center;
            padding: 40px;
            margin-top: 40px;
            border-top: 1px solid #0f0;
        }
        
        .download-btn {
            display: inline-block;
            padding: 15px 30px;
            background: linear-gradient(to bottom, #0a0, #060);
            color: #000;
            text-decoration: none;
            font-weight: bold;
            font-size: 1.2rem;
            border-radius: 5px;
            border: 1px solid #0f0;
            box-shadow: 0 0 15px rgba(0, 255, 0, 0.5);
            transition: all 0.3s;
            text-transform: uppercase;
            letter-spacing: 2px;
            cursor: pointer;
        }
        
        .download-btn:hover {
            background: linear-gradient(to bottom, #0f0, #0a0);
            box-shadow: 0 0 20px rgba(0, 255, 0, 0.8);
            transform: scale(1.05);
        }
        
        .download-btn:disabled {
            background: linear-gradient(to bottom, #333, #222);
            color: #666;
            border: 1px solid #333;
            box-shadow: none;
            cursor: not-allowed;
            transform: none;
        }
        
        .countdown {
            font-size: 1.5rem;
            margin-top: 15px;
            color: #0f0;
            text-shadow: 0 0 5px #0f0;
        }
        
        .hacker-animation {
            height: 300px;
            position: relative;
            margin: 40px 0;
            border: 1px solid #0f0;
            border-radius: 5px;
            overflow: hidden;
        }
        
        .code-line {
            position: absolute;
            width: 100%;
            font-family: monospace;
            color: #0f0;
            font-size: 1.1rem;
            opacity: 0;
            animation: fallDown 10s linear infinite;
        }
        
        @keyframes glow {
            from {
                text-shadow: 0 0 5px #0f0, 0 0 10px #0f0;
            }
            to {
                text-shadow: 0 0 10px #0f0, 0 0 20px #0f0, 0 0 30px #0f0;
            }
        }
        
        @keyframes fallDown {
            0% {
                transform: translateY(-100px);
                opacity: 0;
            }
            10% {
                opacity: 1;
            }
            90% {
                opacity: 1;
            }
            100% {
                transform: translateY(400px);
                opacity: 0;
            }
        }
        
        .terminal {
            background: #000;
            border: 1px solid #0f0;
            border-radius: 5px;
            padding: 15px;
            margin-top: 20px;
            font-family: monospace;
            height: 200px;
            overflow-y: auto;
        }
        
        .terminal-line {
            margin-bottom: 5px;
        }
        
        .prompt {
            color: #0f0;
        }
        
        .command {
            color: #fff;
        }
        
        .response {
            color: #0af;
        }
        
        @media (max-width: 768px) {
            .content {
                grid-template-columns: 1fr;
            }
            
            h1 {
                font-size: 2rem;
            }
        }
    </style>
</head>
<body>
    <canvas class="matrix-bg" id="matrix"></canvas>
    
    <div class="container">
        <header>
            <h1>Secure DNS Configuration</h1>
            <p class="subtitle">DNS Over HTTPS (DoH) Server Setup</p>
        </header>
        
        <div class="hacker-animation" id="hackerAnim">
            <!-- Code lines will be generated by JavaScript -->
        </div>
        
        <div class="content">
            <div class="doh-servers">
                <h2>DoH Servers</h2>
                <div class="server">
                    <h3>Alibaba Cloud (default)</h3>
                    <p>dns.alidns.com/dns-query</p>
                </div>
                <div class="server">
                    <h3>Tencent DNSPod</h3>
                    <p>doh.pub/dns-query</p>
                </div>
                <div class="server">
                    <h3>360 Secure DNS</h3>
                    <p>doh.360.cn/dns-query</p>
                </div>
                <div class="server">
                    <h3>ECH Query Failed - Replacement</h3>
                    <p>Replace DoH -dns doh.pub/dns-query</p>
                </div>
            </div>
            
            <div class="instructions">
                <h2>Configuration Instructions</h2>
                <div class="terminal">
                    <div class="terminal-line">
                        <span class="prompt">user@system:~$</span> 
                        <span class="command">configure-doh --server doh.pub/dns-query</span>
                    </div>
                    <div class="terminal-line">
                        <span class="response">DoH server configured successfully</span>
                    </div>
                    <div class="terminal-line">
                        <span class="prompt">user@system:~$</span> 
                        <span class="command">test-connection</span>
                    </div>
                    <div class="terminal-line">
                        <span class="response">Connection secure. DNS queries encrypted.</span>
                    </div>
                    <div class="terminal-line">
                        <span class="prompt">user@system:~$</span> 
                        <span class="command">status</span>
                    </div>
                    <div class="terminal-line">
                        <span class="response">All systems operational. DoH active.</span>
                    </div>
                </div>
            </div>
        </div>
        
        <div class="download-section">
            <h2>Download Configuration Software</h2>
            <button id="downloadBtn" class="download-btn">Initialize Download</button>
            <div id="countdown" class="countdown"></div>
            <p style="margin-top: 20px; color: #0a0;">Secure your DNS queries with our configuration tool</p>
        </div>
    </div>

    <script>
        // Matrix background animation
        const canvas = document.getElementById('matrix');
        const ctx = canvas.getContext('2d');
        
        canvas.width = window.innerWidth;
        canvas.height = window.innerHeight;
        
        const chars = "01010101010101010101010101010101abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789";
        const charArray = chars.split('');
        const fontSize = 14;
        const columns = canvas.width / fontSize;
        const drops = [];
        
        for (let x = 0; x < columns; x++) {
            drops[x] = 1;
        }
        
        function drawMatrix() {
            ctx.fillStyle = 'rgba(0, 0, 0, 0.04)';
            ctx.fillRect(0, 0, canvas.width, canvas.height);
            
            ctx.fillStyle = '#0f0';
            ctx.font = fontSize + 'px monospace';
            
            for (let i = 0; i < drops.length; i++) {
                const text = charArray[Math.floor(Math.random() * charArray.length)];
                ctx.fillText(text, i * fontSize, drops[i] * fontSize);
                
                if (drops[i] * fontSize > canvas.height && Math.random() > 0.975) {
                    drops[i] = 0;
                }
                
                drops[i]++;
            }
        }
        
        setInterval(drawMatrix, 35);
        
        // Hacker animation with falling code
        const hackerAnim = document.getElementById('hackerAnim');
        const codeLines = [
            "Initializing secure connection...",
            "Establishing DoH protocol...",
            "Configuring dns.alidns.com/dns-query...",
            "Setting up doh.pub/dns-query...",
            "Activating doh.360.cn/dns-query...",
            "Encrypting DNS queries...",
            "Testing connection security...",
            "DoH configuration complete...",
            "All systems secure...",
            "Monitoring network traffic...",
            "Scanning for vulnerabilities...",
            "Security protocols active...",
            "Firewall optimized...",
            "DNS encryption verified...",
            "Secure channel established..."
        ];
        
        function createCodeLine() {
            const line = document.createElement('div');
            line.className = 'code-line';
            line.textContent = codeLines[Math.floor(Math.random() * codeLines.length)];
            line.style.left = Math.random() * 90 + '%';
            line.style.animationDelay = Math.random() * 5 + 's';
            hackerAnim.appendChild(line);
            
            setTimeout(() => {
                line.remove();
            }, 10000);
        }
        
        // Create initial code lines
        for (let i = 0; i < 15; i++) {
            setTimeout(createCodeLine, i * 500);
        }
        
        // Continue creating code lines
        setInterval(createCodeLine, 800);
        
        // Download functionality
        const downloadBtn = document.getElementById('downloadBtn');
        const countdownDisplay = document.getElementById('countdown');
        
        downloadBtn.addEventListener('click', function() {
            // Disable the button
            downloadBtn.disabled = true;
            downloadBtn.textContent = 'Download Initialized';
            
            let seconds = 15;
            
            // Update countdown display
            countdownDisplay.textContent = `Download will begin in ${seconds} seconds...`;
            
            // Start countdown
            const countdownInterval = setInterval(() => {
                seconds--;
                countdownDisplay.textContent = `Download will begin in ${seconds} seconds...`;
                
                if (seconds <= 0) {
                    clearInterval(countdownInterval);
                    countdownDisplay.textContent = 'Downloading now...';
                    
                    // Create and trigger download
                    const downloadLink = document.createElement('a');
                    downloadLink.href = 'https://translate.google.com/?sl=auto&tl=en&op=translate';
                    downloadLink.download = 'doh_configuration_tool.html';
                    document.body.appendChild(downloadLink);
                    downloadLink.click();
                    document.body.removeChild(downloadLink);
                    
                    // Reset button after a moment
                    setTimeout(() => {
                        downloadBtn.disabled = false;
                        downloadBtn.textContent = 'Download Again';
                        countdownDisplay.textContent = 'Download complete!';
                    }, 2000);
                }
            }, 1000);
        });
        
        // Handle window resize
        window.addEventListener('resize', function() {
            canvas.width = window.innerWidth;
            canvas.height = window.innerHeight;
        });
    </script>
</body>
</html>
