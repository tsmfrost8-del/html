#!/bin/bash

# Create the HTML file
cat > index.html << 'HTMLEOF'
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>INKBLOOD STUDIO — Tattoo Artists</title>
<link href="https://fonts.googleapis.com/css2?family=UnifrakturMaguntia&family=Cormorant+Garamond:ital,wght@0,300;0,400;0,600;1,300;1,400&family=Syncopate:wght@400;700&display=swap" rel="stylesheet">
<style>
  :root {
    --black: #080808;
    --deep: #0e0e0e;
    --red: #c0392b;
    --red-bright: #e74c3c;
    --gold: #b8860b;
    --gold-light: #d4a017;
    --white: #f0ece4;
    --grey: #3a3a3a;
    --mid: #1a1a1a;
  }

  *, *::before, *::after { box-sizing: border-box; margin: 0; padding: 0; }
  html { scroll-behavior: smooth; }
  body {
    background: var(--black);
    color: var(--white);
    font-family: 'Cormorant Garamond', serif;
    overflow-x: hidden;
    cursor: crosshair;
  }

  body::before {
    content: '';
    position: fixed;
    inset: 0;
    background-image: url("data:image/svg+xml,%3Csvg viewBox='0 0 200 200' xmlns='http://www.w3.org/2000/svg'%3E%3Cfilter id='n'%3E%3CfeTurbulence type='fractalNoise' baseFrequency='0.9' numOctaves='4' stitchTiles='stitch'/%3E%3C/filter%3E%3Crect width='100%25' height='100%25' filter='url(%23n)' opacity='0.035'/%3E%3C/svg%3E");
    background-size: 200px 200px;
    pointer-events: none;
    z-index: 1000;
    opacity: 0.4;
  }

  .hero {
    min-height: 100vh;
    display: flex;
    flex-direction: column;
    justify-content: center;
    align-items: center;
    text-align: center;
    position: relative;
    padding: 2rem;
    background:
      radial-gradient(ellipse 80% 60% at 50% 100%, rgba(192,57,43,0.15) 0%, transparent 70%),
      var(--black);
    overflow: hidden;
  }

  .hero::after {
    content: '';
    position: absolute;
    bottom: 0; left: 0; right: 0;
    height: 1px;
    background: linear-gradient(90deg, transparent, var(--red), transparent);
  }

  .deco-line { position: absolute; background: var(--red); opacity: 0.18; }
  .deco-line.v1 { width: 1px; height: 40%; top: 10%; left: 12%; animation: pulse 4s ease-in-out infinite; }
  .deco-line.v2 { width: 1px; height: 30%; bottom: 10%; right: 12%; animation: pulse 4s ease-in-out infinite 1s; }
  .deco-line.h1 { height: 1px; width: 6%; top: 30%; left: 5%; }
  .deco-line.h2 { height: 1px; width: 6%; bottom: 30%; right: 5%; }

  @keyframes pulse { 0%,100%{opacity:0.18} 50%{opacity:0.45} }

  .hero-eyebrow {
    font-family: 'Syncopate', sans-serif;
    font-size: 0.62rem;
    letter-spacing: 0.45em;
    color: var(--red-bright);
    text-transform: uppercase;
    margin-bottom: 1.5rem;
    animation: fadeUp 1s ease both 0.2s;
  }

  .hero-title {
    font-family: 'UnifrakturMaguntia', cursive;
    font-size: clamp(3.5rem, 10vw, 9rem);
    line-height: 0.9;
    color: var(--white);
    text-shadow: 0 0 80px rgba(192,57,43,0.4);
    animation: fadeUp 1s ease both 0.4s;
    letter-spacing: 0.02em;
  }

  .hero-sub {
    font-family: 'Cormorant Garamond', serif;
    font-style: italic;
    font-size: clamp(1rem, 2.5vw, 1.4rem);
    font-weight: 300;
    color: rgba(240,236,228,0.55);
    margin-top: 1.2rem;
    letter-spacing: 0.1em;
    animation: fadeUp 1s ease both 0.6s;
  }

  .hero-cta {
    margin-top: 3rem;
    animation: fadeUp 1s ease both 0.8s;
    display: flex;
    gap: 1rem;
    flex-wrap: wrap;
    justify-content: center;
  }

  .btn {
    font-family: 'Syncopate', sans-serif;
    font-size: 0.65rem;
    letter-spacing: 0.3em;
    text-transform: uppercase;
    text-decoration: none;
    padding: 1rem 2.5rem;
    border: 1px solid;
    transition: all 0.3s ease;
    cursor: pointer;
    display: inline-block;
    position: relative;
    overflow: hidden;
  }

  .btn::before {
    content: '';
    position: absolute;
    inset: 0;
    background: currentColor;
    opacity: 0;
    transition: opacity 0.3s;
    transform: scaleX(0);
    transform-origin: left;
    transition: transform 0.3s ease;
  }

  .btn:hover::before { transform: scaleX(1); }
  .btn:hover { color: var(--black) !important; }
  .btn span { position: relative; z-index: 1; }

  .btn-primary { color: var(--red-bright); border-color: var(--red-bright); }
  .btn-primary::before { background: var(--red-bright); }
  .btn-ghost { color: rgba(240,236,228,0.5); border-color: rgba(240,236,228,0.2); }
  .btn-ghost::before { background: rgba(240,236,228,0.5); }

  @keyframes fadeUp {
    from { opacity: 0; transform: translateY(24px); }
    to   { opacity: 1; transform: translateY(0); }
  }

  section { padding: 6rem 2rem; max-width: 1100px; margin: 0 auto; }

  .section-label {
    font-family: 'Syncopate', sans-serif;
    font-size: 0.58rem;
    letter-spacing: 0.5em;
    color: var(--red);
    text-transform: uppercase;
    margin-bottom: 1rem;
  }

  .section-title {
    font-family: 'Cormorant Garamond', serif;
    font-size: clamp(2.2rem, 5vw, 3.8rem);
    font-weight: 300;
    line-height: 1.1;
    margin-bottom: 1.5rem;
  }

  .section-title em { font-style: italic; color: var(--gold-light); }

  .divider {
    width: 100%;
    height: 1px;
    background: linear-gradient(90deg, transparent, var(--grey), transparent);
    margin: 0;
  }

  .styles-grid {
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));
    gap: 1px;
    background: var(--grey);
    margin-top: 3rem;
    border: 1px solid var(--grey);
  }

  .style-card {
    background: var(--deep);
    padding: 2rem 1.8rem;
    position: relative;
    overflow: hidden;
    transition: background 0.3s;
  }

  .style-card::before {
    content: '';
    position: absolute;
    top: 0; left: 0;
    width: 3px; height: 0;
    background: var(--red);
    transition: height 0.4s ease;
  }

  .style-card:hover { background: var(--mid); }
  .style-card:hover::before { height: 100%; }

  .style-num {
    font-family: 'Syncopate', sans-serif;
    font-size: 0.55rem;
    color: var(--red);
    letter-spacing: 0.3em;
    margin-bottom: 1rem;
  }

  .style-name { font-family: 'Cormorant Garamond', serif; font-size: 1.5rem; font-weight: 600; margin-bottom: 0.6rem; }
  .style-desc { font-size: 0.92rem; font-weight: 300; color: rgba(240,236,228,0.5); line-height: 1.6; }

  .booking-section { max-width: 780px; margin: 0 auto; padding: 6rem 2rem; }

  .form-wrapper {
    background: var(--deep);
    border: 1px solid var(--grey);
    padding: 3.5rem;
    position: relative;
  }

  .form-wrapper::before {
    content: '';
    position: absolute;
    top: -1px; left: 3rem; right: 3rem;
    height: 2px;
    background: linear-gradient(90deg, transparent, var(--red), transparent);
  }

  .form-row { display: grid; grid-template-columns: 1fr 1fr; gap: 1.2rem; }

  @media (max-width: 560px) { .form-row { grid-template-columns: 1fr; } }

  .form-group { display: flex; flex-direction: column; gap: 0.5rem; margin-bottom: 1.4rem; }
  .form-group.full { grid-column: 1 / -1; }

  label {
    font-family: 'Syncopate', sans-serif;
    font-size: 0.55rem;
    letter-spacing: 0.35em;
    text-transform: uppercase;
    color: rgba(240,236,228,0.5);
  }

  input, select, textarea {
    background: var(--black);
    border: 1px solid var(--grey);
    color: var(--white);
    padding: 0.85rem 1rem;
    font-family: 'Cormorant Garamond', serif;
    font-size: 1rem;
    outline: none;
    transition: border-color 0.3s;
    width: 100%;
    -webkit-appearance: none;
  }

  input:focus, select:focus, textarea:focus { border-color: var(--red); }
  select option { background: var(--black); }
  textarea { resize: vertical; min-height: 120px; }

  .form-submit { margin-top: 1rem; text-align: right; }

  .btn-submit {
    font-family: 'Syncopate', sans-serif;
    font-size: 0.65rem;
    letter-spacing: 0.3em;
    text-transform: uppercase;
    background: var(--red);
    color: var(--white);
    border: none;
    padding: 1.1rem 3rem;
    cursor: crosshair;
    transition: background 0.3s, transform 0.2s;
  }

  .btn-submit:hover { background: var(--red-bright); transform: translateY(-2px); }
  .btn-submit:active { transform: translateY(0); }

  .form-note {
    margin-top: 1.2rem;
    font-size: 0.82rem;
    font-style: italic;
    color: rgba(240,236,228,0.3);
    text-align: center;
  }

  .success-msg { display: none; text-align: center; padding: 3rem 2rem; }
  .success-msg .icon { font-size: 3rem; margin-bottom: 1rem; display: block; }
  .success-msg h3 { font-family: 'UnifrakturMaguntia', cursive; font-size: 2.5rem; margin-bottom: 0.8rem; color: var(--red-bright); }
  .success-msg p { font-size: 1.1rem; font-style: italic; color: rgba(240,236,228,0.55); }

  footer {
    border-top: 1px solid var(--grey);
    text-align: center;
    padding: 3rem 2rem;
    font-family: 'Syncopate', sans-serif;
    font-size: 0.55rem;
    letter-spacing: 0.4em;
    color: rgba(240,236,228,0.25);
    text-transform: uppercase;
  }

  footer strong { color: var(--red); font-weight: 700; }

  nav {
    position: fixed;
    top: 0; left: 0; right: 0;
    z-index: 100;
    display: flex;
    justify-content: space-between;
    align-items: center;
    padding: 1.5rem 3rem;
    background: linear-gradient(to bottom, rgba(8,8,8,0.95), transparent);
    pointer-events: none;
  }

  nav * { pointer-events: all; }

  .nav-logo {
    font-family: 'UnifrakturMaguntia', cursive;
    font-size: 1.6rem;
    color: var(--white);
    text-decoration: none;
    text-shadow: 0 0 30px rgba(192,57,43,0.5);
  }

  .nav-links { display: flex; gap: 2.5rem; list-style: none; }

  .nav-links a {
    font-family: 'Syncopate', sans-serif;
    font-size: 0.58rem;
    letter-spacing: 0.3em;
    text-transform: uppercase;
    color: rgba(240,236,228,0.5);
    text-decoration: none;
    transition: color 0.3s;
  }

  .nav-links a:hover { color: var(--red-bright); }

  @media (max-width: 600px) {
    .nav-links { display: none; }
    nav { padding: 1.2rem 1.5rem; }
    .form-wrapper { padding: 2rem 1.5rem; }
  }

  .reveal { opacity: 0; transform: translateY(30px); transition: opacity 0.8s ease, transform 0.8s ease; }
  .reveal.visible { opacity: 1; transform: translateY(0); }
</style>
</head>
<body>

<nav>
  <a href="#" class="nav-logo">Inkblood</a>
  <ul class="nav-links">
    <li><a href="#styles">Styles</a></li>
    <li><a href="#booking">Book Now</a></li>
  </ul>
</nav>

<div class="hero">
  <div class="deco-line v1"></div>
  <div class="deco-line v2"></div>
  <div class="deco-line h1"></div>
  <div class="deco-line h2"></div>
  <p class="hero-eyebrow">Est. 2019 &nbsp;·&nbsp; Nairobi, Kenya</p>
  <h1 class="hero-title">Inkblood<br>Studio</h1>
  <p class="hero-sub">Permanent art. Permanent soul.</p>
  <div class="hero-cta">
    <a href="#booking" class="btn btn-primary"><span>Book a Session</span></a>
    <a href="#styles" class="btn btn-ghost"><span>Our Work</span></a>
  </div>
</div>

<div class="divider"></div>
<section id="styles">
  <div class="reveal">
    <p class="section-label">What we do</p>
    <h2 class="section-title">Ink that tells <em>your</em> story</h2>
  </div>
  <div class="styles-grid reveal">
    <div class="style-card">
      <div class="style-num">01</div>
      <div class="style-name">Black & Grey</div>
      <p class="style-desc">Timeless realism rendered in shadow and light. Portraits, nature, and intricate detail work.</p>
    </div>
    <div class="style-card">
      <div class="style-num">02</div>
      <div class="style-name">Neo-Traditional</div>
      <p class="style-desc">Bold outlines meet lush color palettes. Classic subject matter reimagined with depth and dimension.</p>
    </div>
    <div class="style-card">
      <div class="style-num">03</div>
      <div class="style-name">Geometric</div>
      <p class="style-desc">Precision linework, sacred geometry, and mandalas. Math meets mythology on skin.</p>
    </div>
    <div class="style-card">
      <div class="style-num">04</div>
      <div class="style-name">Illustrative</div>
      <p class="style-desc">Fine-line artwork and custom illustrations. Delicate, story-driven, and one of a kind.</p>
    </div>
    <div class="style-card">
      <div class="style-num">05</div>
      <div class="style-name">Japanese</div>
      <p class="style-desc">Irezumi traditions: koi, dragons, peonies, and waves. Rich color and powerful composition.</p>
    </div>
    <div class="style-card">
      <div class="style-num">06</div>
      <div class="style-name">Cover-Ups</div>
      <p class="style-desc">We turn regrets into masterpieces. Consultations available to explore your options.</p>
    </div>
  </div>
</section>

<div class="divider"></div>
<div class="booking-section" id="booking">
  <div class="reveal" style="text-align:center; margin-bottom:3rem;">
    <p class="section-label">Ready to commit?</p>
    <h2 class="section-title">Book Your <em>Session</em></h2>
    <p style="font-size:1.05rem; font-style:italic; color:rgba(240,236,228,0.45); margin-top:0.5rem;">
      Fill in the form below and we'll get back to you within 24 hours.
    </p>
  </div>

  <div class="form-wrapper reveal">
    <form id="bookingForm">
      <div class="form-row">
        <div class="form-group">
          <label for="fname">First Name</label>
          <input type="text" id="fname" name="fname" required placeholder="Jane">
        </div>
        <div class="form-group">
          <label for="lname">Last Name</label>
          <input type="text" id="lname" name="lname" required placeholder="Doe">
        </div>
      </div>
      <div class="form-row">
        <div class="form-group">
          <label for="email">Email Address</label>
          <input type="email" id="email" name="email" required placeholder="you@example.com">
        </div>
        <div class="form-group">
          <label for="phone">Phone / WhatsApp</label>
          <input type="tel" id="phone" name="phone" placeholder="+254 700 000 000">
        </div>
      </div>
      <div class="form-row">
        <div class="form-group">
          <label for="style">Tattoo Style</label>
          <select id="style" name="style" required>
            <option value="" disabled selected>Choose a style…</option>
            <option>Black & Grey</option>
            <option>Neo-Traditional</option>
            <option>Geometric</option>
            <option>Illustrative / Fine Line</option>
            <option>Japanese</option>
            <option>Cover-Up</option>
            <option>Not sure yet</option>
          </select>
        </div>
        <div class="form-group">
          <label for="placement">Placement</label>
          <input type="text" id="placement" name="placement" placeholder="e.g. left forearm">
        </div>
      </div>
      <div class="form-row">
        <div class="form-group">
          <label for="size">Approximate Size</label>
          <select id="size" name="size">
            <option value="" disabled selected>Select size…</option>
            <option>Small (under 5 cm)</option>
            <option>Medium (5–15 cm)</option>
            <option>Large (15–30 cm)</option>
            <option>Extra Large / Sleeve</option>
          </select>
        </div>
        <div class="form-group">
          <label for="date">Preferred Date</label>
          <input type="date" id="date" name="date">
        </div>
      </div>
      <div class="form-group full">
        <label for="description">Describe Your Vision</label>
        <textarea id="description" name="description" placeholder="Tell us about your idea — reference images, symbols, mood, colours…"></textarea>
      </div>
      <div class="form-submit">
        <button type="submit" class="btn-submit">Send Booking Request →</button>
      </div>
      <p class="form-note">Your request is sent directly to our studio. No deposit required to enquire.</p>
    </form>

    <div class="success-msg" id="successMsg">
      <span class="icon">✦</span>
      <h3>Request Received</h3>
      <p>We'll be in touch within 24 hours to confirm your session.<br>Prepare to be inked.</p>
    </div>
  </div>
</div>

<footer>
  <strong>Inkblood Studio</strong> &nbsp;·&nbsp; Nairobi, Kenya &nbsp;·&nbsp; tsmfrost8@gmail.com
</footer>

<script>
  const reveals = document.querySelectorAll('.reveal');
  const observer = new IntersectionObserver(entries => {
    entries.forEach(e => { if (e.isIntersecting) e.target.classList.add('visible'); });
  }, { threshold: 0.12 });
  reveals.forEach(el => observer.observe(el));

  document.getElementById('bookingForm').addEventListener('submit', function(e) {
    e.preventDefault();
    const f = this;
    const subject = encodeURIComponent('Tattoo Booking Request — ' + f.fname.value.trim() + ' ' + f.lname.value.trim());
    const body = encodeURIComponent(
      'New Booking Request — Inkblood Studio\n' +
      '======================================\n\n' +
      'Name:       ' + f.fname.value.trim() + ' ' + f.lname.value.trim() + '\n' +
      'Email:      ' + f.email.value.trim() + '\n' +
      'Phone:      ' + (f.phone.value.trim() || 'Not provided') + '\n\n' +
      'Style:      ' + f.style.value + '\n' +
      'Placement:  ' + (f.placement.value.trim() || 'Not specified') + '\n' +
      'Size:       ' + (f.size.value || 'Not specified') + '\n' +
      'Date:       ' + (f.date.value || 'Flexible') + '\n\n' +
      'Vision:\n' + (f.description.value.trim() || 'No description provided.')
    );
    window.location.href = 'mailto:tsmfrost8@gmail.com?subject=' + subject + '&body=' + body;
    setTimeout(() => {
      f.style.display = 'none';
      document.getElementById('successMsg').style.display = 'block';
    }, 600);
  });
</script>
</body>
</html>
HTMLEOF

# Git setup
echo "# html" >> README.md
git init
git add README.md
git commit -m "first commit"
git branch -M main
git remote add origin https://github.com/tsmfrost8-del/html.git
git push -u origin main
