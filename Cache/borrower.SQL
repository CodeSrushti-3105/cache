-- Borrower table
CREATE TABLE Borrower (
    Roll_no      NUMBER PRIMARY KEY,
    Name         VARCHAR2(50),
    DateOfIssue  DATE,
    NameOfBook   VARCHAR2(100),
    Status       CHAR(1)     
);

-- Fine table
CREATE TABLE Fine (
    Roll_no NUMBER,
    Date_   DATE,
    Amt     NUMBER(10,2),
    FOREIGN KEY (Roll_no) REFERENCES Borrower(Roll_no)
);


DECLARE
    v_rollno Borrower.Roll_no%TYPE := &Roll_no;
    v_name Borrower.Name%TYPE := '&Name';
    v_dateofissue Borrower.DateOfIssue%TYPE := TO_DATE('&DateOfIssue', 'DD-MM-YYYY');
    v_nameofbook Borrower.NameOfBook%TYPE := '&NameOfBook';
    v_status Borrower.Status%TYPE := 'I';  -- Initially Issued
BEGIN
    INSERT INTO Borrower VALUES (v_rollno, v_name, v_dateofissue, v_nameofbook, v_status);
    DBMS_OUTPUT.PUT_LINE('Record inserted successfully for Roll No: ' || v_rollno);
END;
/


DECLARE
    v_rollno Borrower.Roll_no%TYPE := &Roll_no;
    v_date_of_return Fine.Date_%TYPE := TO_DATE('&Date_', 'DD-MM-YYYY');
    v_date_of_issue DATE;
    v_days NUMBER;
    v_fine NUMBER(10, 2);
BEGIN
    SELECT DateOfIssue INTO v_date_of_issue 
    FROM Borrower 
    WHERE Roll_no = v_rollno;

    v_days := v_date_of_return - v_date_of_issue;

    IF v_days > 30 THEN
        v_fine := v_days * 50;
    ELSIF v_days >= 15 THEN
        v_fine := v_days * 5;
    ELSE
        v_fine := 0;
    END IF;

    -- Update book status
    UPDATE Borrower
    SET Status = 'R'
    WHERE Roll_no = v_rollno;

    -- Insert fine record only if applicable
    IF v_fine > 0 THEN
        INSERT INTO Fine(Roll_no, Date_, Amt)
        VALUES (v_rollno, v_date_of_return, v_fine);
        DBMS_OUTPUT.PUT_LINE('Fine recorded: Rs ' || v_fine);
    ELSE
        DBMS_OUTPUT.PUT_LINE('No fine applicable.');
    END IF;

    DBMS_OUTPUT.PUT_LINE('Book returned successfully for Roll No: ' || v_rollno);
END;
/
