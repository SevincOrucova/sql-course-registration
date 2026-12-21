# Tələbələrin kurslara qeydiyyatı - SQL layihəsi

- **Ad, Soyad:** (Sevinc Orucova)
- **Tələbə ID:** (M2026200739)
- **DBMS:** PostgreSQL 16

## Layihə haqqında
Qeydiyyat ofisinin vahid cədvəli 3NF-ə qədər normallaşdırılıb və 6 cədvəlli relyasiyalı bazaya çevrilib:
`departments`, `instructors`, `courses`, `students`, `student_phones`, `enrollments`.

## Fayllar
| Fayl | Məzmun |
|---|---|
| `normalization.pdf` | Anomaliyalar, 1NF, 2NF, 3NF addımları |
| `er_diagram.png` | Son dizaynın ER diaqramı |
| `schema.sql` | CREATE TABLE əmrləri (əvvəlində DROP TABLE IF EXISTS) |
| `data.sql` | Nümunə məlumatlar (7 müəllim, 16 tələbə, 10 kurs, 48 qeydiyyat) |
| `queries.sql` | Q1-Q12 sorğuları |

## Necə işlətmək
Faylları bu ardıcıllıqla işlədin: **schema.sql → data.sql → queries.sql**

Boş verilənlər bazası yaradın (UTF-8 vacibdir, çünki Azərbaycan hərfləri var):
```sql
CREATE DATABASE kurs ENCODING 'UTF8' TEMPLATE template0 LC_COLLATE 'C' LC_CTYPE 'C';
```
Sonra terminalda:
```
psql -U postgres -d kurs -f schema.sql
psql -U postgres -d kurs -f data.sql
psql -U postgres -d kurs -f queries.sql
```
Və ya pgAdmin-də `kurs` bazasında Query Tool açıb hər faylı ardıcıllıqla açıb işlədin.

Qeyd: `queries.sql`-in sonundakı Q11 (UPDATE) və Q12 (DELETE) məlumatı dəyişir; yenidən təmiz vəziyyət üçün schema.sql və data.sql-i təkrar işlədin.
