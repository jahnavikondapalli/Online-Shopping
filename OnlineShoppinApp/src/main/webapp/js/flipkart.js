/**
 * Flipkart E-Commerce Interactive Script
 * Handles Carousel, Countdown Timer, Pincode Checking, and Theme Switcher
 */

document.addEventListener('DOMContentLoaded', () => {
    initCarousel();
    initCountdown();
    initTheme();
    initWishlist();
    initPincodeChecker();
});

/* Hero Carousel */
function initCarousel() {
    const slides = document.querySelectorAll('.fk-slide');
    const dots = document.querySelectorAll('.fk-dot');
    const prevBtn = document.querySelector('.fk-carousel-nav.prev');
    const nextBtn = document.querySelector('.fk-carousel-nav.next');

    if (!slides.length) return;

    let current = 0;
    let timer = null;

    function showSlide(index) {
        slides.forEach(s => s.classList.remove('active'));
        dots.forEach(d => d.classList.remove('active'));

        current = (index + slides.length) % slides.length;
        slides[current].classList.add('active');
        if (dots[current]) dots[current].classList.add('active');
    }

    function startAuto() {
        clearInterval(timer);
        timer = setInterval(() => showSlide(current + 1), 4000);
    }

    if (prevBtn) {
        prevBtn.addEventListener('click', () => {
            showSlide(current - 1);
            startAuto();
        });
    }

    if (nextBtn) {
        nextBtn.addEventListener('click', () => {
            showSlide(current + 1);
            startAuto();
        });
    }

    dots.forEach((dot, idx) => {
        dot.addEventListener('click', () => {
            showSlide(idx);
            startAuto();
        });
    });

    startAuto();
}

/* Deal of the Day Countdown Timer */
function initCountdown() {
    const timerEl = document.getElementById('dealTimer');
    if (!timerEl) return;

    let secondsLeft = 14 * 3600 + 35 * 60 + 20;

    setInterval(() => {
        if (secondsLeft > 0) secondsLeft--;
        const h = Math.floor(secondsLeft / 3600);
        const m = Math.floor((secondsLeft % 3600) / 60);
        const s = secondsLeft % 60;
        timerEl.textContent = `${pad(h)}h : ${pad(m)}m : ${pad(s)}s Left`;
    }, 1000);

    function pad(n) {
        return n < 10 ? '0' + n : n;
    }
}

/* Theme Switcher */
function initTheme() {
    const toggleBtn = document.getElementById('themeToggle');
    const savedTheme = localStorage.getItem('fk-theme') || 'light';
    document.documentElement.setAttribute('data-theme', savedTheme);
    updateThemeIcon(savedTheme);

    if (toggleBtn) {
        toggleBtn.addEventListener('click', () => {
            const current = document.documentElement.getAttribute('data-theme');
            const next = current === 'dark' ? 'light' : 'dark';
            document.documentElement.setAttribute('data-theme', next);
            localStorage.setItem('fk-theme', next);
            updateThemeIcon(next);
        });
    }

    function updateThemeIcon(t) {
        if (!toggleBtn) return;
        toggleBtn.innerHTML = t === 'dark' 
            ? '<i class="fa-solid fa-sun" title="Switch to Light Mode"></i>' 
            : '<i class="fa-solid fa-moon" title="Switch to Dark Mode"></i>';
    }
}

/* Wishlist Heart Toggle */
function initWishlist() {
    document.querySelectorAll('.fk-wishlist-btn').forEach(btn => {
        btn.addEventListener('click', (e) => {
            e.preventDefault();
            e.stopPropagation();
            btn.classList.toggle('active');
            const icon = btn.querySelector('i');
            if (icon) {
                if (btn.classList.contains('active')) {
                    icon.classList.remove('fa-regular');
                    icon.classList.add('fa-solid');
                    showToast('Added to Wishlist!');
                } else {
                    icon.classList.remove('fa-solid');
                    icon.classList.add('fa-regular');
                    showToast('Removed from Wishlist');
                }
            }
        });
    });
}

/* Pincode Checker */
function initPincodeChecker() {
    const checkBtn = document.getElementById('pincodeBtn');
    const pincodeInput = document.getElementById('pincodeInput');
    const resultEl = document.getElementById('pincodeResult');

    if (checkBtn && pincodeInput && resultEl) {
        checkBtn.addEventListener('click', () => {
            const val = pincodeInput.value.trim();
            if (val.length === 6 && !isNaN(val)) {
                resultEl.innerHTML = `<span style="color:var(--fk-green);font-weight:600;"><i class="fa-solid fa-circle-check"></i> Delivery by Tomorrow, 11 PM | FREE Delivery</span>`;
            } else {
                resultEl.innerHTML = `<span style="color:#ef4444;font-weight:500;">Please enter a valid 6-digit Pincode</span>`;
            }
        });
    }
}

/* Toast Message */
function showToast(message) {
    let toast = document.getElementById('fk-toast');
    if (!toast) {
        toast = document.createElement('div');
        toast.id = 'fk-toast';
        toast.style.cssText = `
            position: fixed;
            bottom: 24px;
            left: 50%;
            transform: translateX(-50%);
            background: #212121;
            color: #ffffff;
            padding: 10px 24px;
            border-radius: 4px;
            font-size: 0.9rem;
            font-weight: 500;
            z-index: 9999;
            box-shadow: 0 4px 12px rgba(0,0,0,0.3);
            transition: opacity 0.3s ease;
        `;
        document.body.appendChild(toast);
    }
    toast.textContent = message;
    toast.style.opacity = '1';
    setTimeout(() => {
        toast.style.opacity = '0';
    }, 2500);
}
