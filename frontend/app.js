// Simple dashboard logic for EcoTrack (static JSON)

const companySelect = document.getElementById('companySelect');
const typeSelect = document.getElementById('typeSelect');
const refreshBtn = document.getElementById('refreshBtn');

let rawData = null;
let charts = {};

async function loadData(){
  const res = await fetch('sample_data.json');
  rawData = await res.json();
  populateSelectors();
  renderAll();
}

function populateSelectors(){
  // companies
  rawData.companies.forEach(c => {
    const opt = document.createElement('option'); opt.value = c.company_id; opt.textContent = c.company_name; companySelect.appendChild(opt);
  });
  // types
  rawData.asset_types.forEach(t => {
    const opt = document.createElement('option'); opt.value = t.asset_type_id; opt.textContent = t.asset_type_name; typeSelect.appendChild(opt);
  });
}

function filterData(){
  const company = companySelect.value;
  const type = typeSelect.value;
  const assets = rawData.assets.filter(a => (company==='all' || String(a.company_id)===String(company)) && (type==='all' || String(a.asset_type_id)===String(type)));
  const assetIds = new Set(assets.map(a=>a.asset_id));
  const energy = rawData.energy.filter(e=>assetIds.has(e.asset_id));
  return {assets, energy};
}

function aggregateCo2ByCompany(filtered){
  const co2ByCompany = {};
  rawData.companies.forEach(c=>co2ByCompany[c.company_id]=0);
  filtered.energy.forEach(e=>{
    const asset = rawData.assets.find(a=>a.asset_id===e.asset_id);
    if(asset) co2ByCompany[asset.company_id] = (co2ByCompany[asset.company_id]||0) + (e.estimated_co2_kg||0);
  });
  return co2ByCompany;
}

function aggregateDailyKwh(filtered){
  const daily = {};
  filtered.energy.forEach(e=>{
    daily[e.consumption_date] = (daily[e.consumption_date]||0) + (e.electricity_kwh||0);
  });
  const sortedDates = Object.keys(daily).sort();
  return {dates: sortedDates, values: sortedDates.map(d=>daily[d])};
}

function aggregateByType(filtered){
  const byType = {};
  filtered.assets.forEach(a=>{
    const type = rawData.asset_types.find(t=>t.asset_type_id===a.asset_type_id);
    if(type) byType[type.asset_type_name] = 0;
  });
  filtered.energy.forEach(e=>{
    const asset = filtered.assets.find(a=>a.asset_id===e.asset_id);
    if(asset){
      const type = rawData.asset_types.find(t=>t.asset_type_id===asset.asset_type_id);
      if(type) byType[type.asset_type_name] = (byType[type.asset_type_name]||0) + (e.estimated_co2_kg||0);
    }
  });
  return byType;
}

function topEmitters(filtered, limit=10){
  const totals = {};
  filtered.assets.forEach(a=>totals[a.asset_id]=0);
  filtered.energy.forEach(e=>{ if(totals[e.asset_id]!==undefined) totals[e.asset_id]+= (e.estimated_co2_kg||0); });
  const arr = Object.entries(totals).map(([assetId,val])=>{
    const asset = rawData.assets.find(a=>a.asset_id===Number(assetId));
    const company = rawData.companies.find(c=>c.company_id===asset.company_id);
    const type = rawData.asset_types.find(t=>t.asset_type_id===asset.asset_type_id);
    return {assetName: asset.asset_name, type: type.asset_type_name, company: company.company_name, value: val};
  }).sort((a,b)=>b.value-a.value).slice(0,limit);
  return arr;
}

function renderAll(){
  const filtered = filterData();

  // bar company
  const co2ByCompany = aggregateCo2ByCompany(filtered);
  const labels = rawData.companies.map(c=>c.company_name);
  const dataVals = rawData.companies.map(c=>co2ByCompany[c.company_id]||0);
  renderBar('barCompany', labels, dataVals);

  // line consumption
  const daily = aggregateDailyKwh(filtered);
  renderLine('lineConsumption', daily.dates, daily.values);

  // pie type
  const byType = aggregateByType(filtered);
  renderPie('pieType', Object.keys(byType), Object.values(byType));

  // top emitters
  const top = topEmitters(filtered, 10);
  const tbody = document.querySelector('#topEmitters tbody'); tbody.innerHTML='';
  top.forEach(row=>{
    const tr = document.createElement('tr');
    tr.innerHTML = `<td>${row.assetName}</td><td>${row.type}</td><td>${row.company}</td><td>${row.value.toFixed(3)}</td>`;
    tbody.appendChild(tr);
  });
}

function renderBar(id, labels, data){
  const ctx = document.getElementById(id).getContext('2d');
  if(charts[id]) charts[id].destroy();
  charts[id] = new Chart(ctx, {type:'bar', data:{labels, datasets:[{label:'kg CO2e', data, backgroundColor:'#2b9aa3'}]}, options:{responsive:true}});
}

function renderLine(id, labels, data){
  const ctx = document.getElementById(id).getContext('2d');
  if(charts[id]) charts[id].destroy();
  charts[id] = new Chart(ctx, {type:'line', data:{labels, datasets:[{label:'kWh', data, borderColor:'#1f6f8b', tension:0.3, fill:true, backgroundColor:'rgba(31,111,139,0.08)'}]}, options:{responsive:true}});
}

function renderPie(id, labels, data){
  const ctx = document.getElementById(id).getContext('2d');
  if(charts[id]) charts[id].destroy();
  charts[id] = new Chart(ctx, {type:'pie', data:{labels, datasets:[{data, backgroundColor:['#2b9aa3','#1f6f8b','#67c39a','#f6bb42']} ] , options:{responsive:true}});
}

refreshBtn.addEventListener('click', ()=>renderAll());
companySelect.addEventListener('change', ()=>renderAll());
typeSelect.addEventListener('change', ()=>renderAll());

loadData().catch(err=>{console.error(err); alert('Erreur chargement données: '+err.message)});