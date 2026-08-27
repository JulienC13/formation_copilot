---
Description: Instructions de génération UI/UX pour EcoTrack alignées sur le design Rooted Growth.

Règles CSS & Framework :
- Utilise EXCLUSIVEMENT Tailwind CSS.
- Interdiction d'écrire du CSS inline (style="...").
- Tout le style doit passer par des classes Tailwind et les tokens du design system.
- Le point de référence visuel est le dossier design/ (DESIGN.md + code.html) ; il doit inspirer le rendu final.

Palette de Couleurs (Design System Rooted Growth) :
- Primaire / racine : bg-[#012d1d], text-[#161d1f], border-[#2b694d]
- Secondaire / sage : bg-[#2b694d], bg-[#b0f1cc], text-[#327053]
- Surface : bg-[#f4fafd], bg-[#eef5f7], bg-[#ffffff]
- Sidebar / navigation : bg-[#2b3234], text-[#ebf2f4]
- Typography : Inter, texte principal #161d1f, labels uppercase avec tracking plus fort.

Composants & Bonnes Pratiques :
- Adopte la structure du design : sidebar fixe 280px + header sticky + cards arrondis 2xl + ombres diffuses.
- Utilise les radii et espacements du design system : rounded-2xl, rounded-xl, spacing md/lg/xl.
- Ajoute systématiquement les attributs ARIA pour l'accessibilité.
- Rends l'interface responsive (classes sm:, md:, lg:, xl:).
- Les pages doivent partager la même navigation et la même logique visuelle d'assemblage.
- Les cartes de KPIs, rapports et settings doivent garder la même palette verte, les surfaces claires et les contrastes B2B.
- Les chart cards, inputs et faux graphiques doivent suivre la palette Forest / Sage / Mint et éviter les couleurs rouges agressives.

Action :
- En appliquant strictement cette Skill, génère le composant "EmpreinteKpiCard" et les pages associées en gardant le style Rooted Growth du dossier design.
- Toute création UI doit rester alignée sur le design système et ne jamais s'écarter de la ligne directrice : Tailwind uniquement, sans CSS inline.
---
