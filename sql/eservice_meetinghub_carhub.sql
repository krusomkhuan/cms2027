-- เพิ่มปุ่มบริการออนไลน์ "PT Meeting Hub" และ "CarHub" ต่อท้ายรายการ E-Service (นำเข้าซ้ำได้)
SET NAMES utf8mb4;
INSERT INTO links (title, title_en, url, icon, link_group, sort_order)
  SELECT 'ระบบจองห้องประชุม PT Meeting Hub', 'PT Meeting Hub (Meeting Room Booking)', 'https://www.pticec.ac.th/meetinghub/', 'bi-calendar-check', 'eservice',
         (SELECT COALESCE(MAX(l.sort_order), 0) + 1 FROM links l WHERE l.link_group = 'eservice')
  FROM DUAL
  WHERE NOT EXISTS (SELECT 1 FROM links WHERE title LIKE '%Meeting Hub%');
INSERT INTO links (title, title_en, url, icon, link_group, sort_order)
  SELECT 'ระบบจองรถส่วนกลาง CarHub', 'CarHub (Vehicle Booking)', 'https://www.pticec.ac.th/meetinghub/vehicle/', 'bi-car-front', 'eservice',
         (SELECT COALESCE(MAX(l.sort_order), 0) + 1 FROM links l WHERE l.link_group = 'eservice')
  FROM DUAL
  WHERE NOT EXISTS (SELECT 1 FROM links WHERE title LIKE '%CarHub%');
