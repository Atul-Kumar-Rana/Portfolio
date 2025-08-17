<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Atul Kumar Rana - Portfolio</title>
    <!-- Pixel art font from Google Fonts -->
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Press+Start+2P&display=swap" rel="stylesheet">
    <!-- Tailwind CSS CDN -->
    <script src="https://cdn.tailwindcss.com"></script>
    <style>
        /* Custom Tailwind configuration */
        tailwind.config = {
            theme: {
                extend: {
                    colors: {
                        'pixel-black': '#1c1c1c',
                        'pixel-grey': '#333333',
                        'pixel-light-grey': '#aaaaaa',
                        'pixel-green': '#00ff00',
                    },
                    fontFamily: {
                        'pixel': ['"Press Start 2P"', 'monospace'],
                    },
                },
            },
        };
    </style>
    <style>
        body {
            background-color: #0a0a0a;
            color: #e0e0e0;
            font-family: 'Press Start 2P', monospace;
            overflow-x: hidden;
        }

        /* CRT monitor effect with scanlines */
        body::before {
            content: '';
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            pointer-events: none;
            background: repeating-linear-gradient(
                to bottom,
                transparent 0px,
                transparent 1px,
                rgba(0, 0, 0, 0.2) 2px,
                rgba(0, 0, 0, 0.2) 3px
            );
            z-index: 999;
            opacity: 0.1;
        }

        /* Pixelated box styling with shadow */
        .pixel-box {
            background-color: var(--pixel-black);
            border: 3px solid var(--pixel-grey);
            box-shadow: 6px 6px 0px 0px var(--pixel-grey);
            transition: all 0.2s ease-in-out;
        }

        .pixel-box:hover {
            box-shadow: 8px 8px 0px 0px var(--pixel-light-grey);
        }

        .pixel-link {
            transition: transform 0.1s;
        }

        .pixel-link:active {
            transform: translate(2px, 2px);
            box-shadow: 4px 4px 0px 0px var(--pixel-grey);
        }

        /* Boot-up screen animation */
        #boot-screen {
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background-color: #000;
            z-index: 1000;
            display: flex;
            justify-content: center;
            align-items: center;
            flex-direction: column;
            animation: fade-out 2s forwards 3s;
        }

        @keyframes fade-out {
            from { opacity: 1; }
            to { opacity: 0; visibility: hidden; }
        }

        .boot-text {
            color: #00ff00;
            font-size: 1rem;
            text-shadow: 0 0 5px #00ff00;
            animation: blink 0.5s infinite;
        }

        .boot-text.glitch {
            animation: boot-glitch 1s infinite;
        }
        
        @keyframes boot-glitch {
            0% { transform: translate(0); }
            20% { transform: translate(-2px, 2px); }
            40% { transform: translate(-2px, -2px); }
            60% { transform: translate(2px, 2px); }
            80% { transform: translate(2px, -2px); }
            100% { transform: translate(0); }
        }

        @keyframes blink {
            50% { opacity: 0; }
        }
    </style>
</head>
<body class="bg-pixel-black text-pixel-light-grey font-pixel">

    <!-- Boot-up screen -->
    <div id="boot-screen">
        <p class="boot-text glitch">SYSTEM BOOTING</p>
    </div>

    <main class="container mx-auto p-6 md:p-12 relative z-10">
        
        <!-- Header Section -->
        <header class="text-center mb-16 pt-8">
            <h1 class="text-2xl md:text-4xl text-pixel-green font-bold mb-4">
                [ATUL KUMAR RANA]
            </h1>
            <p id="typewriter-text" class="text-md md:text-xl text-pixel-light-grey font-thin mb-8">
                <span id="typing-content"></span><span class="typing-cursor">_</span>
            </p>
            <div class="flex flex-col md:flex-row justify-center space-y-4 md:space-y-0 md:space-x-8 text-xs md:text-sm">
                <a href="#summary" class="pixel-link p-2 bg-pixel-grey border-2 border-pixel-light-grey rounded-sm hover:bg-pixel-black">ABOUT_ME.TXT</a>
                <a href="#skills" class="pixel-link p-2 bg-pixel-grey border-2 border-pixel-light-grey rounded-sm hover:bg-pixel-black">SKILLS.LOG</a>
                <a href="#projects" class="pixel-link p-2 bg-pixel-grey border-2 border-pixel-light-grey rounded-sm hover:bg-pixel-black">PROJECTS.EXE</a>
                <a href="#contact" class="pixel-link p-2 bg-pixel-grey border-2 border-pixel-light-grey rounded-sm hover:bg-pixel-black">CONTACT.EML</a>
            </div>
        </header>

        <!-- Summary Section -->
        <section id="summary" class="pixel-box p-6 rounded-sm shadow-md mb-12">
            <h2 class="text-xl md:text-2xl font-bold mb-4">_ ABOUT ME</h2>
            <p class="text-sm md:text-base">
                A highly motivated and skilled Computer Science and Engineering student with a strong foundation in full-stack development and cloud technologies. Proficient in Java, Spring Boot, and React.js, with hands-on experience in AWS, Docker, and Kubernetes. Seeking to leverage my technical expertise and problem-solving skills in a challenging role.
            </p>
        </section>

        <!-- Technical Skills Section -->
        <section id="skills" class="pixel-box p-6 rounded-sm shadow-md mb-12">
            <h2 class="text-xl md:text-2xl font-bold mb-6">_ TECHNICAL SKILLS</h2>
            <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-6 text-sm md:text-base">
                <div>
                    <h3 class="font-bold text-pixel-green mb-2">> Languages</h3>
                    <p>Java, C, Python, HTML, CSS, JavaScript</p>
                </div>
                <div>
                    <h3 class="font-bold text-pixel-green mb-2">> Frameworks</h3>
                    <p>Spring Boot, React.js</p>
                </div>
                <div>
                    <h3 class="font-bold text-pixel-green mb-2">> Cloud & DevOps</h3>
                    <p>AWS, Docker, Kubernetes, CI/CD, Prometheus, Grafana, cAdvisor, DigitalOcean</p>
                </div>
                <div>
                    <h3 class="font-bold text-pixel-green mb-2">> Databases</h3>
                    <p>MySQL, Data Mining</p>
                </div>
                <div>
                    <h3 class="font-bold text-pixel-green mb-2">> Developer Tools</h3>
                    <p>Git, GitHub</p>
                </div>
                <div>
                    <h3 class="font-bold text-pixel-green mb-2">> Concepts</h3>
                    <p>Operating System, DBMS, OOP in Java, Computer Networks, Software Engineering</p>
                </div>
            </div>
        </section>

        <!-- Experience Section -->
        <section id="experience" class="pixel-box p-6 rounded-sm shadow-md mb-12">
            <h2 class="text-xl md:text-2xl font-bold mb-4">_ EXPERIENCE</h2>
            <div class="space-y-6 text-sm md:text-base">
                <div>
                    <h3 class="font-bold text-pixel-green">Microsoft Learn Student Ambassadors</h3>
                    <p class="text-xs text-pixel-light-grey mb-2">Cloud Domain Technical Lead | Bhubaneswar, IN | Present</p>
                    <ul class="list-disc list-inside mt-2 space-y-1">
                        <li>Organized and led workshops on Cloud and GitHub, and conducted hackathons attended by over 500 students.</li>
                        <li>Deployed and managed web applications on AWS and DigitalOcean VMs, ensuring smooth deployment, scalability, and reliable performance.</li>
                        <li>Architected and implemented solutions for more than 3 cloud projects using Python, Git, CI/CD, Docker, AWS, and DigitalOcean.</li>
                    </ul>
                </div>
            </div>
        </section>

        <!-- Projects Section -->
        <section id="projects" class="pixel-box p-6 rounded-sm shadow-md mb-12">
            <h2 class="text-xl md:text-2xl font-bold mb-6">_ PROJECTS</h2>
            <div class="grid grid-cols-1 lg:grid-cols-2 gap-6 text-sm md:text-base">

                <!-- Project Card 1: Veyon -->
                <div class="pixel-box p-4 rounded-sm hover:box-shadow-none">
                    <h3 class="font-bold text-pixel-green mb-2">> Veyon</h3>
                    <p class="text-xs text-pixel-light-grey mb-2">Technologies: Spring Boot, MySQL, React.js, JavaScript, Tailwind, OAuth</p>
                    <p>Developed a health monitoring system for diabetic patients with secure OAuth access, enabling users to track health data, receive reminders, and gain insights.</p>
                </div>

                <!-- Project Card 2: PrepX -->
                <div class="pixel-box p-4 rounded-sm hover:box-shadow-none">
                    <h3 class="font-bold text-pixel-green mb-2">> PrepX</h3>
                    <p class="text-xs text-pixel-light-grey mb-2">Technologies: Spring Boot, MySQL, React.js, JWT, Java, Maven</p>
                    <p>Engineered an online preparation and assessment platform with secure JWT-based authentication, user management, and features for quizzes, progress tracking, and CSV data imports.</p>
                </div>

                <!-- Project Card 3: LEDGERLY -->
                <div class="pixel-box p-4 rounded-sm hover:box-shadow-none">
                    <h3 class="font-bold text-pixel-green mb-2">> LEDGERLY</h3>
                    <p class="text-xs text-pixel-light-grey mb-2">Technologies: AWS, Docker, Prometheus, Grafana, cAdvisor</p>
                    <p>Engineered a monthly expense tracking application hosted on AWS, implementing robust monitoring and load balancing to ensure high efficiency and performance.</p>
                </div>

                <!-- Project Card 4: Echo Mail -->
                <div class="pixel-box p-4 rounded-sm hover:box-shadow-none">
                    <h3 class="font-bold text-pixel-green mb-2">> Echo Mail</h3>
                    <p class="text-xs text-pixel-light-grey mb-2">Technologies: AWS Services, SMTP Protocols, Flask</p>
                    <p>Developed a scalable solution for sending bulk emails efficiently using AWS resources like Lambda, EC2, and S3, ensuring high deliverability.</p>
                </div>

                <!-- Project Card 5: File Wizard -->
                <div class="pixel-box p-4 rounded-sm hover:box-shadow-none">
                    <h3 class="font-bold text-pixel-green mb-2">> File Wizard</h3>
                    <p class="text-xs text-pixel-light-grey mb-2">Technologies: AWS Services, Flask</p>
                    <p>Created a cloud-based file conversion project on AWS, utilizing services such as S3, EC2, and Lambda to convert files from PDF to DOC format.</p>
                </div>
            </div>
        </section>

        <!-- Achievements Section -->
        <section id="achievements" class="pixel-box p-6 rounded-sm shadow-md mb-12">
            <h2 class="text-xl md:text-2xl font-bold mb-4">_ ACHIEVEMENTS</h2>
            <ul class="list-disc list-inside text-sm md:text-base space-y-2">
                <li>Qualified for JEE Advanced (93rd percentile in JEE Mains).</li>
                <li>Public speaking experience at society events.</li>
            </ul>
        </section>

        <!-- Contact Section -->
        <section id="contact" class="pixel-box p-6 rounded-sm shadow-md mb-12">
            <h2 class="text-xl md:text-2xl font-bold mb-4">_ CONTACT</h2>
            <div class="text-sm md:text-base space-y-4">
                <p>Feel free to reach out to me for collaborations or just to say hello!</p>
                <div class="flex flex-col md:flex-row md:space-x-8 space-y-4 md:space-y-0">
                    <a href="mailto:atulrana.dev@gmail.com" class="pixel-link p-2 bg-pixel-grey border-2 border-pixel-light-grey rounded-sm text-center">EMAIL_ME.EML</a>
                    <a href="https://github.com/your-github" class="pixel-link p-2 bg-pixel-grey border-2 border-pixel-light-grey rounded-sm text-center">GITHUB.LINK</a>
                    <a href="https://www.linkedin.com/in/your-linkedin" class="pixel-link p-2 bg-pixel-grey border-2 border-pixel-light-grey rounded-sm text-center">LINKEDIN.LINK</a>
                    <a href="https://example.com/your-resume.pdf" class="pixel-link p-2 bg-pixel-grey border-2 border-pixel-light-grey rounded-sm text-center">DOWNLOAD_RESUME.PDF</a>
                </div>
            </div>
        </section>
    </main>

    <script>
        // --- Boot-up and typing effects ---
        window.onload = function() {
            const bootScreen = document.getElementById('boot-screen');
            const typingTextElement = document.getElementById('typing-content');
            const textToType = "DEVELOPMENT AND DEVOPS";
            let charIndex = 0;

            function type() {
                if (charIndex < textToType.length) {
                    typingTextElement.textContent += textToType.charAt(charIndex);
                    charIndex++;
                    setTimeout(type, 70);
                }
            }

            // Start typing after boot screen fades out
            setTimeout(() => {
                type();
            }, 3500); // Should be after the fade-out animation ends

            // --- Particle background animation (from previous version) ---
            const canvas = document.createElement('canvas');
            canvas.id = 'bg-canvas';
            document.body.appendChild(canvas);
            const ctx = canvas.getContext('2d');
            let particles = [];

            function init() {
                canvas.width = window.innerWidth;
                canvas.height = window.innerHeight;
                particles = [];
                const numberOfParticles = (canvas.height * canvas.width) / 15000;
                for (let i = 0; i < numberOfParticles; i++) {
                    const size = (Math.random() * 1.5) + 0.5;
                    const x = Math.random() * innerWidth;
                    const y = Math.random() * innerHeight;
                    const directionX = (Math.random() * 0.2) - 0.1;
                    const directionY = (Math.random() * 0.2) - 0.1;
                    const color = `rgba(170, 170, 170, ${Math.random() * 0.5 + 0.1})`;
                    particles.push(new Particle(x, y, directionX, directionY, size, color));
                }
            }

            class Particle {
                constructor(x, y, directionX, directionY, size, color) {
                    this.x = x;
                    this.y = y;
                    this.directionX = directionX;
                    this.directionY = directionY;
                    this.size = size;
                    this.color = color;
                }

                draw() {
                    ctx.beginPath();
                    ctx.arc(this.x, this.y, this.size, 0, Math.PI * 2, false);
                    ctx.fillStyle = this.color;
                    ctx.fill();
                }

                update() {
                    if (this.x + this.size > canvas.width || this.x - this.size < 0) {
                        this.directionX = -this.directionX;
                    }
                    if (this.y + this.size > canvas.height || this.y - this.size < 0) {
                        this.directionY = -this.directionY;
                    }
                    this.x += this.directionX;
                    this.y += this.directionY;
                    this.draw();
                }
            }

            function animate() {
                requestAnimationFrame(animate);
                ctx.clearRect(0, 0, innerWidth, innerHeight);
                for (let i = 0; i < particles.length; i++) {
                    particles[i].update();
                }
            }

            window.addEventListener('resize', init);
            
            init();
            animate();
        };

    </script>
</body>
</html>
