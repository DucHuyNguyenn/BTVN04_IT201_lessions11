USE RikkeiClinicDB;
-- tạo PROCESURE

DELIMITER $$

CREATE PROCEDURE GetPatientDebt(
    IN p_patient_id INT,
    IN p_phone VARCHAR(15),
    OUT p_total_due DECIMAL(18,2),
    OUT p_message VARCHAR(100)
)
BEGIN

    -- Trường hợp NULL cả 2
    IF p_patient_id IS NULL AND p_phone IS NULL THEN

        SET p_total_due = 0;
        SET p_message = 'Loi: Vui long nhap ID hoac so dien thoai';

    -- Tìm theo ID
    ELSEIF p_patient_id IS NOT NULL THEN

        SELECT pi.total_due
        INTO p_total_due
        FROM Patient_Invoices pi
        JOIN Patients p
            ON pi.patient_id = p.patient_id
        WHERE p.patient_id = p_patient_id;

        IF p_total_due IS NULL THEN
            SET p_total_due = 0;
            SET p_message = 'Khong tim thay benh nhan';
        ELSE
            SET p_message = 'Tra cuu thanh cong';
        END IF;

    -- Tìm theo Phone
    ELSE

        SELECT pi.total_due
        INTO p_total_due
        FROM Patient_Invoices pi
        JOIN Patients p
            ON pi.patient_id = p.patient_id
        WHERE p.phone = p_phone;

        IF p_total_due IS NULL THEN
            SET p_total_due = 0;
            SET p_message = 'Khong tim thay benh nhan';
        ELSE
            SET p_message = 'Tra cuu thanh cong';
        END IF;

    END IF;

END $$

DELIMITER ;

CALL GetPatientDebt(
    1,
    NULL,
    @total_due,
    @message
);

SELECT @total_due, @message;

CALL GetPatientDebt(
    NULL,
    '0901111222',
    @total_due,
    @message
);

SELECT @total_due, @message;

CALL GetPatientDebt(
    NULL,
    NULL,
    @total_due,
    @message
);

SELECT @total_due, @message;

CALL GetPatientDebt(
    999,
    NULL,
    @total_due,
    @message
);

SELECT @total_due, @message;

-- BƯỚC 1:
-- Nhận dữ liệu đầu vào gồm:
-- + Mã bệnh nhân
-- + Số điện thoại

-- BƯỚC 2:
-- Kiểm tra:
-- Nếu ID và Phone đều NULL
-- => chặn truy vấn
-- => trả thông báo lỗi

-- BƯỚC 3:
-- Nếu có ID
-- => tìm công nợ theo ID

-- BƯỚC 4:
-- Nếu không có ID nhưng có Phone
-- => tìm công nợ theo Phone

-- BƯỚC 5:
-- Nếu không tìm thấy dữ liệu
-- => trả công nợ = 0
-- => trả thông báo không tìm thấy

-- BƯỚC 6:
-- Nếu tìm thấy
-- => trả tổng công nợ
-- => trả thông báo thành công
