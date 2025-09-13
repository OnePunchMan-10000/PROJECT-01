const canvas = document.getElementById('gameCanvas');
const ctx = canvas.getContext('2d');

// Game variables
const bird = {
    x: 50,
    y: 150,
    width: 20,
    height: 20,
    gravity: 0.5,
    lift: -8,
    velocity: 0
};

const pipes = [];
const pipeWidth = 40;
const pipeGap = 100;
const pipeSpeed = 2;

let score = 0;
let gameFrame = 0;
let gameOver = false;

// Load images (optional, for better visuals)
// const birdImg = new Image();
// birdImg.src = 'bird.png';

// const pipeNorthImg = new Image();
// pipeNorthImg.src = 'pipeNorth.png';

// const pipeSouthImg = new Image();
// pipeSouthImg.src = 'pipeSouth.png';

// Game loop
function gameLoop() {
    if (gameOver) return;

    ctx.clearRect(0, 0, canvas.width, canvas.height);

    // Bird physics
    bird.velocity += bird.gravity;
    bird.y += bird.velocity;

    // Draw bird
    ctx.fillStyle = 'yellow';
    ctx.fillRect(bird.x, bird.y, bird.width, bird.height);

    // Generate pipes
    if (gameFrame % 90 === 0) { // Generate a new pipe every 90 frames
        let pipeY = Math.random() * (canvas.height - pipeGap - 60) + 30; // Random height for the gap
        pipes.push({
            x: canvas.width,
            y: pipeY,
            width: pipeWidth,
            gap: pipeGap
        });
    }

    // Move and draw pipes
    for (let i = 0; i < pipes.length; i++) {
        let p = pipes[i];
        p.x -= pipeSpeed;

        // Draw top pipe
        ctx.fillStyle = 'green';
        ctx.fillRect(p.x, 0, p.width, p.y);
        // Draw bottom pipe
        ctx.fillRect(p.x, p.y + p.gap, p.width, canvas.height - (p.y + p.gap));

        // Collision detection with pipes
        if (
            bird.x < p.x + p.width &&
            bird.x + bird.width > p.x &&
            (
                bird.y < p.y ||
                bird.y + bird.height > p.y + p.gap
            )
        ) {
            gameOver = true;
        }

        // Increase score
        if (p.x + p.width < bird.x && !p.scored) {
            score++;
            p.scored = true;
        }

        // Remove off-screen pipes
        if (p.x + p.width < 0) {
            pipes.shift();
        }
    }

    // Ground collision
    if (bird.y + bird.height > canvas.height || bird.y < 0) {
        gameOver = true;
    }

    // Display score
    ctx.fillStyle = 'black';
    ctx.font = '20px Arial';
    ctx.fillText(`Score: ${score}`, 10, 25);

    gameFrame++;
    requestAnimationFrame(gameLoop);
}

// Handle bird jump
document.addEventListener('keydown', e => {
    if (e.code === 'Space' && !gameOver) {
        bird.velocity = bird.lift;
    }
    if (e.code === 'Enter' && gameOver) {
        // Restart game
        location.reload();
    }
});

// Start the game
gameLoop();
