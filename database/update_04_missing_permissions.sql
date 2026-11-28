-- Add missing Sprint 4 permissions without resetting existing role assignments.
-- Apply after update_01_promotions.sql and update_02_staff_schedule.sql.
SET XACT_ABORT ON;
BEGIN TRANSACTION;

INSERT INTO dbo.Quyen (TenQuyen, MoTa)
SELECT s.TenQuyen, s.MoTa
FROM (VALUES
    (N'promotion.view', N'Xem chuong trinh khuyen mai va luot su dung'),
    (N'promotion.manage', N'Tao/sua/bat/tat khuyen mai'),
    (N'report.view', N'Xem bao cao'),
    (N'employee.view', N'Xem ho so nhan vien va lich phan ca'),
    (N'employee.manage', N'Quan ly nhan vien, ca lam viec, phan ca'),
    (N'schedule.view', N'Xem ca lam viec va lich lam cua minh')
) AS s (TenQuyen, MoTa)
WHERE NOT EXISTS (SELECT 1 FROM dbo.Quyen q WHERE q.TenQuyen = s.TenQuyen);

-- Seed defaults for the newly added features only; preserve all other grants.
INSERT INTO dbo.VaiTroQuyen (VaiTroID, QuyenID)
SELECT v.VaiTroID, q.QuyenID
FROM dbo.VaiTro v
CROSS JOIN dbo.Quyen q
WHERE (
    (v.VaiTroID IN (1, 2) AND q.TenQuyen IN (
        N'promotion.view', N'promotion.manage', N'report.view',
        N'employee.view', N'employee.manage', N'schedule.view'
    ))
    OR (v.VaiTroID = 3 AND q.TenQuyen = N'schedule.view')
)
AND NOT EXISTS (
    SELECT 1 FROM dbo.VaiTroQuyen vq
    WHERE vq.VaiTroID = v.VaiTroID AND vq.QuyenID = q.QuyenID
);

COMMIT TRANSACTION;
GO
