# AGENTS.md — SN2-Mod-Template

กติกาสำหรับ **AI agent ทุกยี่ห้อ** (Claude Code / Codex) ที่เข้ามาทำงานใน repo นี้
**กติกาฉบับเต็มอยู่ที่หอบังคับการ** → [`../Bon-Skill-Manager/AGENTS.md`](../Bon-Skill-Manager/AGENTS.md)

> **Bon ไม่ใช่โปรแกรมเมอร์ — agent ต้องรันคำสั่งให้เสมอ ไม่ใช่สอนให้รันเอง**

## repo นี้คืออะไร

**Template เริ่มมอด UE4SS ของ Subnautica 2** — `ExampleMod/` + `deploy.sh` + LICENSE
มอดตัวอื่นในระบบ ([[SN2-Haste]], [[SN2-Resonator-Enhanced]]) ตั้งต้นจากที่นี่

## เริ่มงาน

1. `git pull`
2. อ่าน [README.md](README.md) — เป็นไฟล์สถานะของ repo นี้ด้วย

## จบงาน

1. อัปเดต [README.md](README.md) — แก้อะไรในโครง / ทำไม
2. commit + push **ทันที** (ห้ามค้างไว้ไม่ push)

## ทำงานหลาย agent — ห้ามพลาด

- **ห้ามค้างงานไว้โดยไม่ push** — agent อีกตัว pull ไปไม่เห็น แล้วแก้ทับ = conflict
- **repo หนึ่งตัว ทำทีละ agent**
- **commit message ระบุ agent ที่ทำ** (`Co-Authored-By: ...`)
- **push ไม่ผ่านให้ `git pull --rebase`** · ห้าม force push เด็ดขาด

## ข้อห้ามที่พลาดบ่อย

- ❌ ห้ามลบ `.gitattributes` (บังคับ LF — หายแล้วเกิด CRLF churn ทั้ง repo บน Windows)
- ❌ ห้าม clone repo นี้ซ้ำไว้ที่อื่น — ที่อยู่มีที่เดียวคือ `00_Claude Code/`
- ❌ **ห้ามเอางานเฉพาะของมอดตัวใดตัวหนึ่งมาใส่ที่นี่** — ที่นี่เก็บเฉพาะโครงกลาง
- ❌ ห้ามลบไฟล์ของ Bon โดยไม่ถาม

## เฉพาะ repo นี้ ⚠️

- **แก้ที่นี่ = กระทบมอดใหม่ทุกตัวในอนาคต** แต่ **ไม่ย้อนกลับไปแก้มอดที่แตกไปแล้วเอง**
  ถ้าแก้บั๊กในโครง ต้องบอก Bon ว่ามอดตัวไหนบ้างที่ควรตามไปแก้ด้วย
- ทดสอบ `deploy.sh` จริงต้องมี **Windows + เกมติดตั้ง + UE4SS** (รันจาก Git Bash)
  เครื่องที่ไม่มีให้บอก Bon อย่าเดาว่าผ่าน
