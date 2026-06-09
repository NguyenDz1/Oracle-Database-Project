--CauII.1
CREATE USER DTH216282QLDuAn IDENTIFIED BY DTH216282QLDuAn 
DEFAULT TABLESPACE USERS QUOTA 2M ON USERS;
GRANT CREATE SESSION,  CREATE TABLE TO DTH216282QLDuAn;
--CauII.2.a
CREATE TABLE ChuDuAn 
( 
 MaChuDuAn NVARCHAR2(4) check (regexp_like(MaChuDuAn, '\d{4}')) PRIMARY KEY, 
 TenChuDuAn NVARCHAR2(50), 
 DiaChi NVARCHAR2(50)
 );
 CREATE TABLE ChuThau (
    MaChuThau NVARCHAR2(4) CONSTRAINT pk_ChuThau PRIMARY KEY,
    TenChuThau NVARCHAR2(50) NOT NULL,
    NguoiDaiDien NVARCHAR2(50) NOT NULL,
    DiaChiChuThau NVARCHAR2(50) NOT NULL,
    VonDieuLe INTEGER NOT NULL,
    CONSTRAINT chk_MaChuThau_Format CHECK (REGEXP_LIKE(MaChuThau, '^C{3}$')),
    CONSTRAINT chk_VonDieuLe CHECK (VonDieuLe > 0)
);
create table DuAn
(
  MaDuAn nvarchar2(4) primary key,
  TenDuAn nvarchar2(50),
  DiaChiDuAn nvarchar2(50),
  KinhPhiDuTru number,
  MaChuDuAn nvarchar2(4) constraint MaChuDuAn_FK references ChuDuAn(MaChuDuAn)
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
CREATE USER DTH216282BanGD IDENTIFIED BY DTH216282BanGD 
DEFAULT TABLESPACE USERS QUOTA 2M ON USERS;

CREATE USER DTH216282ChuThau IDENTIFIED BY DTH216282ChuThau
DEFAULT TABLESPACE USERS QUOTA 2M ON USERS;
GRANT UPDATE ON ChuThau TO DTH216282ChuThau;

CREATE USER DTH216282KeToan IDENTIFIED BY DTH216282KeToan 
DEFAULT TABLESPACE USERS QUOTA 2M ON USERS;
GRANT INSERT, UPDATE ON ChiTietThiCong TO DTH216282KeToan;

CREATE USER DTH216282QuanTri IDENTIFIED BY DTH216282QuanTri 
DEFAULT TABLESPACE USERS QUOTA 2M ON USERS;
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


