<!DOCTYPE html><html lang="en">
<head>
<meta charset="UTF-8" />
<meta name="viewport" content="width=device-width, initial-scale=1.0" />
<title>For Sari</title><style>
    body {
        margin: 0;
        height: 100vh;
        display: flex;
        justify-content: center;
        align-items: center;
        background: #FFF5E6; /* لون سكري */
        font-family: Arial, sans-serif;
        overflow: hidden;
    }

    .screen {
        text-align: center;
    }

    input {
        padding: 12px 20px;
        border-radius: 25px;
        border: none;
        font-size: 18px;
        outline: none;
        text-align: center;
    }

    button {
        margin-top: 15px;
        padding: 10px 25px;
        border: none;
        border-radius: 25px;
        font-size: 16px;
        cursor: pointer;
        background: #FF69B4;
        color: white;
    }

    .container {
        position: relative;
        width: 470px; /* تكبير القلب */
        height: 470px; /* تكبير القلب */
        display: none;
        justify-content: center;
        align-items: center;
    }

    svg {
        width: 100%;
        height: 100%;
    }

    .heart-path {
        fill: none;
        stroke: #FF1493;
        stroke-width: 6;
        stroke-linecap: round;
        stroke-linejoin: round;
        stroke-dasharray: 1500;
        stroke-dashoffset: 1500;
    }

    .draw {
        animation: drawHeart 3s ease forwards;
    }

    @keyframes drawHeart {
        to { stroke-dashoffset: 0; }
    }

    .text {
        position: absolute;
        text-align: center;
        color: #FF1493;
        font-size: 32px;
        font-weight: bold;
        opacity: 0;
        transform: scale(0.5);
    }

    .showText {
        animation: showText 1.5s ease forwards;
        animation-delay: 3s;
    }

    @keyframes showText {
        to { opacity: 1; transform: scale(1); }
    }

    .floating-hearts span {
        position: absolute;
        bottom: -50px;
        color: #FF69B4;
        font-size: 20px;
        animation: floatUp linear infinite;
        opacity: 0.7;
    }

    @keyframes floatUp {
        0% { transform: translateY(0) scale(0.5); opacity: 0; }
        20% { opacity: 1; }
        100% { transform: translateY(-110vh) scale(1.2); opacity: 0; }
    }
</style></head><body><!-- Screen 1 --><div class="screen" id="loginScreen">
    <h2>اكتب اسم احلى شخص بالعالم </h2>
    <input type="text" id="nameInput" placeholder="   🤍✨ اكتب هنا ياروحي " />
    <br>
    <button onclick="checkName()">دخول</button>
</div><!-- Screen 2 --><div class="container" id="loveScreen">
    <svg viewBox="0 0 512 512">
        <path id="heart" class="heart-path" d="M256 464 C256 464, 40 300, 40 160 C40 80, 100 40, 160 40 C220 40, 256 90, 256 90 C256 90, 292 40, 352 40 C412 40, 472 80, 472 160 C472 300, 256 464, 256 464"/>
    </svg><div class="text" id="loveText">I love you Sari 💝💝</div>

</div><div class="floating-hearts" id="hearts"></div><script>
    function checkName() {
        const value = document.getElementById('nameInput').value.trim().toLowerCase();
        if (value === 'ساري' || value === 'sari') {
            document.getElementById('loginScreen').style.display = 'none';
            const loveScreen = document.getElementById('loveScreen');
            loveScreen.style.display = 'flex';

            document.getElementById('heart').classList.add('draw');
            document.getElementById('loveText').classList.add('showText');

            startHearts();
            startStars();
        } else {
            alert('غلط يا روحي، قلبي كان ينتظر إجابة ثانية 💖');
        }
    }

    function startHearts() {
        const heartsContainer = document.getElementById('hearts');
        function createHeart() {
            const heart = document.createElement('span');


heart.innerHTML = '💖';
            heart.style.left = Math.random() * window.innerWidth + 'px';
            heart.style.animationDuration = (4 + Math.random() * 4) + 's';
            heart.style.fontSize = (16 + Math.random() * 30) + 'px';
            heartsContainer.appendChild(heart);
            setTimeout(() => heart.remove(), 8000);
        }
        setInterval(createHeart, 400);
    }

    function startStars() {
        for (let i = 0; i < 20; i++) {
            const star = document.createElement('span');
            star.innerHTML = '✨';
            star.style.position = 'absolute';
            star.style.left = Math.random() * window.innerWidth + 'px';
            star.style.top = Math.random() * window.innerHeight + 'px';
            star.style.fontSize = (12 + Math.random() * 20) + 'px';
            star.style.opacity = 0.7;
            document.body.appendChild(star);
            animateStar(star);
        }
    }

    function animateStar(star) {
        let x = parseFloat(star.style.left);
        let y = parseFloat(star.style.top);
        const dx = (Math.random() - 0.5) * 0.5;
        const dy = (Math.random() - 0.5) * 0.5;
        function move() {
            x += dx; y += dy;
            star.style.left = x + 'px';
            star.style.top = y + 'px';
            requestAnimationFrame(move);
        }
        move();
    }
</script></body>
</html>
