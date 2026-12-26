#let navy=rgb("16324f")
#let ink=rgb("102438")
#let teal=rgb("0e7769")
#let blue=rgb("1d61a7")
#let crimson=rgb("9f2b2b")
#let rose=rgb("fdf2f2")
#let pale=rgb("eef5fc")
#let mint=rgb("eaf7f3")
#let gray=rgb("51667c")
#let rule=rgb("c7d6e2")
#let sand=rgb("fff6e6")
#let gold=rgb("995010")
#let slate=rgb("f5f7fa")
#let sans=("Microsoft YaHei","Noto Sans")
#let face=("Noto Serif","STSong","SimSun")
#let ui(body,size:10pt,c:navy,w:"bold")=text(font:sans,size:size,fill:c,weight:w,body)
#let hair()=line(length:100%,stroke:0.55pt+rule)
#let kw(body)=text(font:sans,weight:"bold",fill:navy,body)
#let hl(body)=text(font:sans,weight:"bold",fill:crimson,body)

#let badge(tier)={
  let (label,bg,fg)=if tier=="S" {("★★★ 核心必考",rgb("9f2b2b"),white)}
    else if tier=="A" {("★★ 高频考点",rgb("0e7769"),white)}
    else if tier=="B" {("★ 零基础地基",rgb("1d61a7"),white)}
    else if tier=="R" {("○ 备查 · 上次已考",rgb("6e7f91"),white)}
    else {(tier,rgb("35516d"),white)}
  box(fill:bg,radius:2.5pt,inset:(x:6pt,y:2.5pt),ui(label,size:8.2pt,c:fg))
}

#let book(title,strap,foot,by:"Your Name",body)={
  set document(title:title,author:by)
  set text(lang:"zh",region:"CN",font:face,size:10.0pt,fill:ink)
  set par(justify:true,leading:0.66em,spacing:0.56em)
  set page(paper:"a4",margin:(x:15mm,top:18.5mm,bottom:16.5mm),
    header: context if counter(page).get().first()>1 {
      ui([#link(<index>)[#title] #h(1fr) #strap],size:8pt,c:gray,w:"regular")
      v(1.3mm); hair()
    },
    footer: context if counter(page).get().first()>1 {
      hair(); v(1.3mm)
      ui([#foot #h(1fr) 第 #counter(page).display("1",both:false) / #counter(page).final().first() 页],size:8pt,c:gray,w:"regular")
    })
  show strong: x=>ui(x.body,size:1em,c:navy)
  show raw: set text(font:("Consolas","Microsoft YaHei"),size:0.93em,fill:blue)
  show heading.where(level:1): x=>block(width:100%,fill:navy,inset:(x:10.5pt,y:6.5pt),radius:3.5pt,below:6.5pt,sticky:true)[#ui(x.body,size:13.8pt,c:white)]
  show heading.where(level:2): x=>block(width:100%,above:8.5pt,below:4pt,inset:(left:6.5pt),stroke:(left:2.8pt+teal),sticky:true)[#ui(x.body,size:11.4pt)]
  body
}

#let cover(
  course,edition,eng,subtitle,focus,
  by:"Your Name",
  role:"内容核验与本人校对",
  avatar:none,
  sig:none,
  series:"教学讲义",
  kicker:"CO-AUTHORED · EXPLAINED · PROOFREAD BY",
  credits:(
    ("Codex 6.3 Astra","代码实测与工程骨架","mark_openai.svg"),
    ("Gemini Neon","深度精讲、图解与润色","mark_gemini.svg"),
  )
)={
  set page(fill:rgb("fcfbf7"))
  place(top+left,dx:-15mm,dy:-18.5mm,rect(width:210mm,height:7mm,fill:ink,stroke:(bottom:1.4mm+teal)))
  v(16mm)
  ui([#eng #h(1fr) #edition],size:8.8pt,c:gray,w:"regular");v(1.5mm);hair()
  v(0.95fr)
  align(center)[
    #text(font:"STZhongsong",size:34pt,fill:ink,course)
    #v(4mm)
    #text(font:"STZhongsong",size:24pt,fill:navy,series)
    #v(5.5mm)
    #line(length:28mm,stroke:1.8pt+teal)
    #v(5mm)
    #ui(subtitle,size:11.8pt,c:rgb("334155"),w:"regular")
    #v(5.5mm)
    #box(fill:white,stroke:0.55pt+rule,radius:11pt,inset:(x:13pt,y:5.5pt))[#ui(focus,size:9.3pt,c:rgb("334155"),w:"regular")]
  ]
  v(1.24fr)
  hair();v(4.5mm)
  align(center)[#text(font:sans,size:7.8pt,fill:rgb("64748b"),tracking:0.12em,kicker)]
  v(5mm)
  let med_icon(p)=box(
    width:9.2mm,height:9.2mm,radius:50%,fill:white,stroke:0.6pt+rgb("c4d3df"),
    align(center+horizon,image(p,width:5.2mm,height:5.2mm))
  )
  let med_photo(p)=box(
    width:9.2mm,height:9.2mm,radius:50%,inset:0.9pt,fill:rgb("fcfbf7"),stroke:0.65pt+rgb("b4c7d6"),
    box(width:100%,height:100%,radius:50%,clip:true,image(p,width:100%,height:100%,fit:"cover"))
  )
  let med(p)=if p==none {none} else if p.ends-with(".svg") {med_icon(p)} else {med_photo(p)}
  let entries=credits.map(c=>(
    c.at(0),
    c.at(1),
    if c.len()>2 {c.at(2)} else {none},
    if c.len()>3 {c.at(3)} else {none},
  )) + ((by,role,avatar,sig),)
  let has_any_med=entries.any(e=>e.at(2)!=none)
  let has_any_sig=entries.any(e=>e.at(3)!=none)
  let sigcol(name,desc,m,s)=align(center)[
    #if has_any_med {
      box(height:9.2mm,align(center+horizon,if m!=none {med(m)}))
      v(2.6mm)
    }
    #if has_any_sig {
      box(height:12.6mm,align(center+horizon,
        if s!=none { image(s,height:12.2mm) }
        else { text(font:("Segoe Script","Monotype Corsiva","Noto Serif"),size:14.4pt,fill:ink,name) }
      ))
      v(-0.4mm)
    } else {
      text(font:("Segoe Script","Monotype Corsiva","Noto Serif"),size:14.4pt,fill:ink,name)
      v(1.6mm)
    }
    #line(length:38mm,stroke:0.5pt+rgb("cbd5e1"))
    #v(1.8mm)
    #text(font:sans,size:7.6pt,fill:rgb("64748b"),desc)
  ]
  grid(columns:range(entries.len()).map(_=>1fr),gutter:6mm,align:top,
    ..entries.map(e=>sigcol(e.at(0),e.at(1),e.at(2),e.at(3))))
  v(7.5mm)
}

#let contents(extra:[]) = {
  pagebreak(weak:true)
  [#metadata("index") <index>]
  block(fill:rgb("f7f9fc"),stroke:0.55pt+rule,inset:12pt,radius:5pt,width:100%)[
    #ui("目录    /    CONTENTS",size:13.5pt)
    #v(1.5mm)#hair()
    #context for h in query(heading.where(level:1)) {
      let loc=h.location()
      block(width:100%,above:4.4pt,below:4.4pt,link(loc,[#ui(h.body,size:9.8pt) #box(width:1fr,repeat[ #text(fill:rule)[·] ]) #ui(str(counter(page).at(loc).first()),c:teal,size:9.8pt)]))
    }
  ]
  extra
}

#let partban(num,title,desc)={
  pagebreak(weak:true)
  block(width:100%,fill:rgb("f3f7fb"),stroke:(left:4pt+navy,rest:0.5pt+rule),inset:(x:12pt,y:7.5pt),radius:3pt,below:7pt)[
    #ui(num,size:8.5pt,c:teal) #h(8pt) #ui(title,size:12.6pt,c:navy)
    #v(2pt)
    #text(size:9.1pt,fill:gray,desc)
  ]
}

#let unit(title,id:none,tier:none,brk:true)={
  if brk { pagebreak(weak:true) }
  heading(level:1,title)
  if id!=none {[#metadata(id)#label(id)]}
  if tier!=none {
    v(-2pt)
    badge(tier)
    v(4pt)
  }
}

#let sec(body)=heading(level:2,outlined:false,bookmarked:true,body)

#let boxnote(title,body,kind:"key")={
  let (c,bg)=if kind=="warn" {(gold,sand)}
    else if kind=="task" {(blue,pale)}
    else if kind=="exam" {(crimson,rose)}
    else if kind=="think" {(navy,slate)}
    else {(teal,mint)}
  block(width:100%,inset:(x:9pt,y:6pt),above:5.5pt,below:5.5pt,fill:bg,stroke:(left:2.6pt+c),radius:(right:3pt),breakable:false)[
    #ui(title,c:c,size:9.7pt)#v(2pt)
    #body
  ]
}

// Breakable box for long verbatim exam answers or rich step walkthroughs
#let examcard(title,body)={
  block(width:100%,inset:(x:10pt,y:6.5pt),above:6pt,below:6pt,fill:rgb("fffafa"),stroke:(left:3pt+crimson,rest:0.45pt+rgb("ebd0d0")),radius:3pt,breakable:true)[
    #ui(title,c:crimson,size:9.9pt)#v(2.5pt)
    #body
  ]
}

#let stepcard(num,title,body)={
  block(width:100%,inset:(x:9pt,y:5.5pt),above:4.5pt,below:4.5pt,fill:rgb("f7fafd"),stroke:(left:2.6pt+blue,rest:0.4pt+rule),radius:3pt,breakable:false)[
    #box(fill:blue,radius:2pt,inset:(x:4.5pt,y:1.2pt),ui(num,size:8.2pt,c:white)) #h(4pt) #ui(title,size:9.8pt,c:navy)
    #v(2pt)
    #body
  ]
}

#let tab(cols,headers,..rows)={
  set text(size:9.3pt)
  set par(justify:false,leading:0.56em)
  table(columns:cols,inset:(x:6pt,y:4.2pt),align:left+horizon,stroke:(bottom:0.45pt+rule),
    fill:(x,y)=>if y==0 {rgb("e5eef5")} else if calc.even(y){rgb("f6f9fb")},
    table.header(..headers.map(h=>ui(h,size:9.2pt))),..rows.pos())
}

#let code(body,lang:"java",size:8.7pt)={
  set par(justify:false,leading:0.37em,spacing:0pt)
  block(width:100%,fill:rgb("f5f8fb"),stroke:0.5pt+rule,inset:7pt,radius:3pt,breakable:false)[
    #set text(size:size)
    #raw(body.trim(),lang:lang,block:true)
  ]
}

#let compare(left_title,left_body,right_title,right_body,left_kind:"bad",right_kind:"good")={
  let lc=if left_kind=="bad" {crimson} else {navy}
  let lbg=if left_kind=="bad" {rose} else {pale}
  let rc=if right_kind=="good" {teal} else {blue}
  let rbg=if right_kind=="good" {mint} else {pale}
  grid(columns:(1fr,1fr),gutter:8pt,
    block(width:100%,inset:8pt,fill:lbg,stroke:(top:2.4pt+lc,rest:0.45pt+rule),radius:3pt,breakable:false)[
      #ui(left_title,c:lc,size:9.8pt)#v(3pt)#left_body
    ],
    block(width:100%,inset:8pt,fill:rbg,stroke:(top:2.4pt+rc,rest:0.45pt+rule),radius:3pt,breakable:false)[
      #ui(right_title,c:rc,size:9.8pt)#v(3pt)#right_body
    ])
}

#let flow(..nodes)={
  let a=nodes.pos()
  let c=()
  for (i,n) in a.enumerate(){
    if i>0 {c.push(ui("→",c:teal,size:12.5pt))}
    c.push(block(width:100%,fill:if calc.even(i){pale}else{mint},inset:(x:3pt,y:6.5pt),radius:3pt,align(center,ui(n,size:9.6pt))))
  }
  grid(columns:range(c.len()).map(i=>if calc.even(i){1fr}else{auto}),gutter:4pt,align:horizon,..c)
}

#let source(id,where,what,tier:none)=block(width:100%,below:5pt)[
  #link(label("src-"+id),box(fill:pale,inset:(x:5pt,y:2.4pt),radius:2pt,ui(id+"  /  "+where,c:blue,size:8.2pt)))
  #if tier!=none { h(5pt); badge(tier) }
  #h(1fr)
  #ui(what,size:8.4pt,c:gray,w:"regular")
]

#let prose(entries,id)={
  let x=entries.at(id)
  if x.trim()!="" {
    block(width:100%,inset:(x:9pt,y:6.5pt),above:6pt,below:6pt,fill:rgb("f6f9fc"),stroke:(left:2.8pt+navy,rest:0.45pt+rule),radius:3pt,breakable:false)[
      #ui("举一反三  ·  本节心法",c:navy,size:9.5pt)#v(2pt)
      #set par(justify:true,leading:0.62em,spacing:0.46em)
      #for p in x.split("\n\n"){par(text(size:9.4pt,fill:ink,p))}
    ]
  }
}
