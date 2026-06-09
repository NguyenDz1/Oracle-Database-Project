--GIAI BAI DE 01
--Cau II.1
--Tao User_QLDuAn
create user UserQLDuAn identified by UserQLDuAn
default tablespace users quota 5M on users;

--Cap quyen dang nhap CSDL, tao bang
grant create session, create table to UserQLDuAn;
--Cau II.2.a
--Tao cac bang
create table DuAn
(
  MaDuAn nvarchar2(4) primary key,
  TenDuAn nvarchar2(50),
  DiaChiDuAn nvarchar2(50),
  KinhPhiDuTru number,
  MaChuDuAn nvarchar2(4) constraint MaChuDuAn_FK references ChuDuAn(MaChuDuAn)
);
create table ChuDuAn
(
  MaChuDuAn nvarchar2(4) primary key,
  TenChuDuAn nvarchar2(50),
  DiaChi nvarchar2(50)
);

create table ChuThau
(
  MaChuThau nvarchar2(4) primary key,
  TenChuThau nvarchar2(50),
  NguoiDaiDien nvarchar2(50),
  DiaChiChuThau nvarchar2(50),
  VonDieuLe number
);
create table ChiTietThiCong
(
  MaChuThau nvarchar2(4) constraint MaChuThau_FK references ChuThau(MaChuThau),
  MaDuAn nvarchar2(4) constraint MaDuAn_FK references DuAn(MaDuAn),
  NgayBatDau Date,
  SoNgayThiCong integer,
  NgayKetThuc Date,
  TienThiCong integer,
  constraint KhoaChinh primary key (MaChuThau,MaDuAn)
);

--Cau II.2.b
--Bang ChuDuAn
INSERT INTO ChuDuAn VALUES (  '0001', 'Cong ty thiet ke xay dung so 3','100 Hoa Binh, Can Tho');
INSERT INTO ChuDuAn VALUES (  '0002', 'Cong ty thiet ke xay dung Binh An','12 Tran Hung Dao, Long Xuyen, An Giang');
INSERT INTO ChuDuAn VALUES (  '0003', 'Le Tien Phat','141 Tran Binh Trong, Q5, TP.HCM');

--Bang ChuThau
INSERT INTO ChuThau VALUES (  'C001', 'Cong ty xay dung so 1','Nguyen Van Thai','120 Le Thi Minh Khai, CT',2000);
INSERT INTO ChuThau VALUES (  'C002', 'Cong ty TNHH Ngoc Hau','Tran Van Cong','21 Cao Ba Quat, CT',60000);
INSERT INTO ChuThau VALUES (  'C003', 'Cong ty Lien doanh Dong Xuyen','Nguyen Huu Chau','120 Le Loi,Dong Xuyen, LX, AG',40000);
INSERT INTO ChuThau VALUES (  'C004', 'Cong ty xay dung so 2','Bui Van Thanh','230 Dien Bien Phu, LX, AG',80000);

--Bang DuAn
INSERT INTO DuAn VALUES (  'P001', 'Kho chua gao','Thoai Son, An Giang',300,'0001' );
INSERT INTO DuAn VALUES (  'P002', 'Khu dan cu My Xuyen','My Xuyen, Long Xuyen, An Giang',9000,'0003' );
INSERT INTO DuAn VALUES (  'P003', 'Trung tam thuong mai Plaza','Binh Thuy, Can Tho',5000,'0002' );
INSERT INTO DuAn VALUES (  'P004', 'Hoi truong H1','UBND tinh Can Tho',1000,'0003' );
--Bang ChiThietThiCong
--Chinh ngay he thong trong Oracle
alter session set NLS_DATE_FORMAT='dd/mm/yyyy';
INSERT INTO ChiTietThiCong VALUES ('C001','P001',to_date('14/7/2012','dd/mm/yyyy'), 60,'',100 );
INSERT INTO ChiTietThiCong VALUES ('C001','P002',to_date('12/6/2012','dd/mm/yyyy'), 180,'',3000 );
INSERT INTO ChiTietThiCong VALUES ('C001','P003',to_date('20/7/2012','dd/mm/yyyy'), 20,'',1000 );
INSERT INTO ChiTietThiCong VALUES ('C002','P001',to_date('25/5/2012','dd/mm/yyyy'), 100,'',100 );
INSERT INTO ChiTietThiCong VALUES ('C002','P002',to_date('10/6/2012','dd/mm/yyyy'), 150,'',5000 );
INSERT INTO ChiTietThiCong VALUES ('C002','P003',to_date('30/7/2012','dd/mm/yyyy'), 180,'',3000 );
INSERT INTO ChiTietThiCong VALUES ('C003','P001',to_date('20/6/2012','dd/mm/yyyy'), 10,'',100 );
INSERT INTO ChiTietThiCong VALUES ('C003','P002',to_date('16/5/2012','dd/mm/yyyy'), 60,'',1000 );
INSERT INTO ChiTietThiCong VALUES ('C003','P003',to_date('20/7/2012','dd/mm/yyyy'), 40,'',1000 );
INSERT INTO ChiTietThiCong VALUES ('C004','P001',to_date('23/6/2012','dd/mm/yyyy'), 90,'',50 );

--Chinh ngay he thong trong Oracle
alter session set NLS_DATE_FORMAT='dd/mm/yyyy';

-- Cau 3
-- 3.a
--User UserBanGD
--+Tao UserBanGD (dung tren sys tao)
create user UserBanGD identified by UserBanGD
default tablespace users quota 2M on users;
--Chu y: (Dung tren userQLDuAn (create table) de cap quyen Select, Update... )
--+Cap quyen Update, Insert, Delete cho tat ca cac bang 
GRANT Update, Insert, Delete ON DuAn to UserBanGD;
GRANT Update, Insert, Delete ON ChuDuAn to UserBanGD;
GRANT Update, Insert, Delete ON ChuThau to UserBanGD;
GRANT Update, Insert, Delete ON ChiTietThiCong to UserBanGD;
GRANT select ON ChiTietThiCong to UserBanGD;

--User UserChuThau
--+Tao UserChuThau (dung tren sys tao)
create user UserChuThau identified by UserChuThau
default tablespace users quota 2M on users;
--+Cap quyen Update cho bang ChuThau
GRANT Update ON ChuThau to UserChuThau;

--+Cap quyen Update cho bang ChuThau
GRANT update ON ChuThau to UserChuThau;
--User UserKeToan
--+Tao UserKeToan (dung tren sys tao)
create user UserKeToan identified by UserKeToan
default tablespace users quota 2M on users;
--+Cap quyen Update, Insert tren bang ChiTietThiCong
GRANT Update, Insert ON ChiTietThiCong to UserKeToan;
--+Cap quyen Insert, Update cho bang ChiTietThiCong
GRANT Update, Insert ON ChiTietThiCong to UserKeToan;
GRANT select ON ChiTietThiCong to UserKeToan;
--User UserQuanTri
--+Tao UserQuanTri (dung tren sys tao)
create user UserQuanTri identified by UserQuanTri
default tablespace users quota 2M on users;
--+Cap quyen Update, Insert, Delete cho tat ca cac bang 
GRANT Update, Insert, Delete ON DuAn to UserQuanTri;
GRANT Update, Insert, Delete ON ChuDuAN to UserQuanTri;
GRANT Update, Insert, Delete ON ChuThau to UserQuanTri;
GRANT Update, Insert, Delete ON ChiTietThiCong to UserQuanTri;

-- UPDATE tren table HangHoa (khong co quyen)
revoke update on HangHoa from UserQuanTri;
-- Cau 3.b
CREATE ROLE r_SelectAll;
GRANT r_SelectAll TO UserBanGD, UserChuThau, UserKeToan, UserQuanTri;

GRANT SELECT ON DuAn TO r_SelectAll;
GRANT SELECT ON ChuDuAN TO r_SelectAll;
GRANT SELECT ON ChuThau TO r_SelectAll;
GRANT SELECT ON ChiTietThiCong TO r_SelectAll;

--Cau 3c
update UserQLDuAn.ChiTietThiCong CTTC set CTTC.NgayKetThuc= CTTC.NgayBatDau + CTTC.SoNgayThiCong;
grant create session to UserKeToan;
commit;
select * from UserQLDuAn.ChiTietThiCong;

--Cau 4
--Dung ben Sys cap quyen create procedure cho UserQLDuAn
grant create procedure to UserQLDuAn;
-- Dem chu thau thi cong
create or replace function DemChuThau(VMaDuAn char) return number
IS
  SoChuThau number;
begin
  SoChuThau := 0;
  for CountChuThau in
    (select MaChuThau from ChiTietThiCong where MaDuAn=VMaDuAn)
  loop
    SoChuThau:= SoChuThau + 1;
  end loop;
  return SoChuThau;
end DemChuThau;
--Goi Ham 
select distinct DemChuThau('P001') as SoChuThau from ChiTietThiCong;

-- Cau II.5
grant create session to UserBanGD;
grant create session to UserKeToan;
-- dong 1
SET TRANSACTION ISOLATION LEVEL READ COMMITTED;
-- d2
UPDATE UserQLDuAn.ChiTietThiCong
SET TienThiCong = 150 WHERE MaChuThau = 'C001' and MaDuAn = 'P001'; 
-- d3
SET TRANSACTION ISOLATION LEVEL READ COMMITTED;
-- d4
UPDATE UserQLDuAn.ChiTietThiCong
SET TienThiCong = 200 WHERE MaChuThau = 'C001' and MaDuAn = 'P001'; 
-- d5
COMMIT;
-- d6
UPDATE UserQLDuAn.ChiTietThiCong
SET TienThiCong = 200 WHERE MaChuThau = 'C001' and MaDuAn = 'P001'; 
-- d7
Select * from UserQLDuAn.ChiTietThiCong;
-- d8
COMMIT;
-- d9
Select * from UserQLDuAn.ChiTietThiCong;







