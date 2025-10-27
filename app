<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Street FC Showdown — Registration</title>
<style>
:root{
  --accent:#ffdd00;
  --accent-2:#ff6f00;
  --bg-dark:#070707;
  --card:#0f1113;
  --muted:#e0e0e0;
}
*{box-sizing:border-box;}
body{
  margin:0;
  font-family: 'Poppins', sans-serif;
  color:#fff;
  background:#000;
}
.hero{
  position:relative;
  min-height:400px;
  display:flex;
  align-items:center;
  justify-content:center;
  padding:40px 20px;
  background-image: url('https://images.unsplash.com/photo-1506744038136-46273834b3fb?auto=format&fit=crop&w=1600&q=80'); /* football stadium */
  background-size:cover;
  background-position:center;
  filter:contrast(1.1) saturate(1.3);
}
.hero::before{
  content:'';
  position:absolute;
  inset:0;
  background: linear-gradient(180deg, rgba(0,0,0,0.4) 0%, rgba(0,0,0,0.8) 100%);
  z-index:0;
}
.header-inner{
  position:relative;
  z-index:2;
  text-align:center;
  max-width:1000px;
  width:100%;
}
.title h1{
  margin:0;
  font-size:3rem;
  letter-spacing:1px;
  color:var(--accent);
  text-shadow: 2px 2px 8px #000;
}
.title p{
  margin:10px 0 0;
  font-size:1.2rem;
  color:var(--muted);
  text-shadow: 1px 1px 5px #000;
}
.container{
  max-width:1100px;
  margin:-60px auto 60px;
  padding:20px;
  display:grid;
  grid-template-columns: 1fr 450px;
  gap:20px;
  align-items:start;
}
.card{
  background: linear-gradient(180deg, rgba(255,255,255,0.03), rgba(255,255,255,0.008));
  border-radius:12px;
  padding:20px;
  border:1px solid rgba(255,255,255,0.05);
  box-shadow: 0 12px 40px rgba(0,0,0,0.7);
}
.card h2{
  margin:0 0 12px 0;
  color:var(--accent-2);
  text-shadow: 1px 1px 4px #000;
}
.meta{
  display:flex;
  gap:12px;
  align-items:center;
  color:var(--muted);
  font-size:0.95rem;
}
#teamList{ margin-top:12px; }
.team-row{
  display:flex;
  justify-content:space-between;
  gap:12px;
  align-items:center;
  padding:12px;
  border-radius:8px;
  background: linear-gradient(90deg, rgba(255,255,255,0.01), rgba(255,255,255,0.005));
  margin-bottom:10px;
  border-left:4px solid var(--accent);
}
.team-info{ font-size:0.95rem; color:#fff; }
.team-sub{ font-size:0.85rem; color:var(--muted); margin-top:4px; }
.team-actions{ display:flex; gap:8px; align-items:center; }
.btn{
  background:var(--accent);
  color:#000;
  border:none;
  padding:10px 14px;
  border-radius:10px;
  font-weight:700;
  cursor:pointer;
  transition:0.2s;
}
.btn:hover{ background:var(--accent-2); color:#fff; }
.btn.ghost{
  background:transparent;
  color:var(--muted);
  border:1px solid rgba(255,255,255,0.05);
  font-weight:600;
}
.small{
  padding:6px 10px;
  font-size:0.88rem;
  border-radius:8px;
}
form{
  display:flex;
  flex-direction:column;
  gap:12px;
}
label{ font-size:0.9rem; color:var(--muted); }
input, textarea{
  padding:10px 12px;
  border-radius:10px;
  border:none;
  background:#111;
  color:#fff;
  outline:1px solid rgba(255,255,255,0.02);
  font-size:0.95rem;
}
textarea{ min-height:100px; resize:vertical; }
.helpers{
  display:flex;
  justify-content:space-between;
  align-items:center;
  margin-top:8px;
}
.admin-bar{
  display:flex;
  gap:10px;
  align-items:center;
  justify-content:flex-end;
  margin-top:12px;
}
.admin-indicator{
  background:linear-gradient(90deg,var(--accent), var(--accent-2));
  color:#000;
  padding:6px 12px;
  border-radius:999px;
  font-weight:700;
  font-size:0.9rem;
}
.modal-back{
  position:fixed; inset:0; display:none; align-items:center; justify-content:center;
  background:rgba(0,0,0,0.7); z-index:9999;
}
.modal{
  background:#0a0a0a; padding:20px; border-radius:14px; max-width:500px; width:100%;
  border:1px solid rgba(255,255,255,0.05);
}
.modal h3{ margin-top:0; color:var(--accent-2); }
@media (max-width:980px){
  .container{ grid-template-columns: 1fr; margin-top:20px; padding:12px; }
  .title h1{ font-size:2.2rem }
}
</style>
</head>
<body>

<div class="hero" role="banner">
  <div class="header-inner">
    <div class="title">
      <h1>Street FC Showdown</h1>
      <p>The Ultimate Street Football Tournament</p>
      <div style="margin-top:10px; font-size:1rem; color:var(--accent)">
        Registration Fee: 12 KD • Contact: 50794966
      </div>
    </div>
  </div>
</div>

<div class="container">
  <!-- Registered Teams (Admin only) -->
  <div class="card" id="teamCard" style="display:none;">
    <h2>Registered Teams</h2>
    <div id="teamList">
      <p style="color:var(--muted)">No teams registered yet.</p>
    </div>
  </div>

  <!-- Registration Form -->
  <div class="card form-wrap">
    <h2>Register Your Team</h2>
    <form id="registerForm" autocomplete="off">
      <label for="teamName">Team Name *</label>
      <input id="teamName" name="teamName" placeholder="e.g., Thunder FC" required>

      <label for="captainName">Captain's Name *</label>
      <input id="captainName" name="captainName" placeholder="Full name" required>

      <label for="contactInfo">Contact *</label>
      <input id="contactInfo" name="contactInfo" placeholder="Phone or Email" required>

      <label for="players">Players (optional)</label>
      <textarea id="players" placeholder="List player names (comma separated)"></textarea>

      <div class="helpers">
        <div style="display:flex; gap:10px;">
          <button class="btn small" type="submit">Register Team</button>
          <button class="btn ghost small" type="reset">Reset</button>
        </div>
      </div>
    </form>

    <div class="admin-bar">
      <button class="btn ghost" id="adminToggle">Admin Login</button>
      <div id="adminStatus" class="admin-indicator" style="display:none;">ADMIN</div>
    </div>
  </div>
</div>

<!-- Admin Modal -->
<div class="modal-back" id="modalBack">
  <div class="modal" role="dialog" aria-modal="true">
    <h3>Admin Login</h3>
    <input id="adminPasswordInput" type="password" placeholder="Enter password" style="width:100%; margin-top:10px;">
    <div style="display:flex; gap:8px; margin-top:12px; justify-content:flex-end;">
      <button class="btn" id="adminLoginBtn">Login</button>
      <button class="btn ghost" id="adminCancelBtn">Cancel</button>
    </div>
    <div id="loginMsg" style="margin-top:8px; color:#ff8585; display:none;"></div>
  </div>
</div>

<script>
const STORAGE_KEY = 'streetfc_teams';
const ADMIN_PASSWORD = 'StreetFCAdmin2025!';
let teams = JSON.parse(localStorage.getItem(STORAGE_KEY)) || [];
let isAdmin = sessionStorage.getItem('streetfc_is_admin') === 'true';

const form = document.getElementById('registerForm');
const teamList = document.getElementById('teamList');
const teamCard = document.getElementById('teamCard');
const adminToggle = document.getElementById('adminToggle');
const adminStatus = document.getElementById('adminStatus');
const modalBack = document.getElementById('modalBack');
const adminLoginBtn = document.getElementById('adminLoginBtn');
const adminCancelBtn = document.getElementById('adminCancelBtn');
const adminPasswordInput = document.getElementById('adminPasswordInput');

function renderTeams(){
  if(!isAdmin){ 
    teamCard.style.display='none'; 
    return; 
  }
  teamCard.style.display='block';
  if(!teams.length){
    teamList.innerHTML = '<p style="color:var(--muted)">No teams registered yet.</p>';
    return;
  }
  let html = '';
  teams.forEach((t,idx)=>{
    html += `<div class="team-row">
      <div class="team-info"><strong>${idx+1}. ${t.teamName}</strong>
      <div class="team-sub">Captain: ${t.captainName} • Contact: ${t.contactInfo}</div></div>
    </div>`;
  });
  teamList.innerHTML = html;
}

form.addEventListener('submit', e=>{
  e.preventDefault();
  const teamName = document.getElementById('teamName').value.trim();
  const captainName = document.getElementById('captainName').value.trim();
  const contactInfo = document.getElementById('contactInfo').value.trim();
  const players = document.getElementById('players').value.trim();
  if(!teamName||!captainName||!contactInfo){ alert('Please fill required fields'); return;}
  teams.push({teamName,captainName,contactInfo,players});
  localStorage.setItem(STORAGE_KEY,JSON.stringify(teams));
  renderTeams();
  form.reset();
});

adminToggle.addEventListener('click', ()=>{
  modalBack.style.display='flex';
  adminPasswordInput.value='';
  adminPasswordInput.focus();
});

adminCancelBtn.addEventListener('click', ()=> modalBack.style.display='none');

adminLoginBtn.addEventListener('click', ()=>{
  if(adminPasswordInput.value === ADMIN_PASSWORD){
    isAdmin=true;
    sessionStorage.setItem('streetfc_is_admin','true');
    modalBack.style.display='none';
    adminStatus.style.display='inline-block';
    alert('Admin logged in');
    renderTeams();
  } else {
    document.getElementById('loginMsg').style.display='block';
    document.getElementById('loginMsg').textContent='Incorrect password';
  }
});

// Initial check
if(isAdmin){
  adminStatus.style.display='inline-block';
}
renderTeams();
</script>

</body>
</html>
