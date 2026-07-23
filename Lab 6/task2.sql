CONNECT hr/hr@localhost:1521/XEPDB1

SET SERVEROUTPUT ON

DECLARE
 v_cid COUNTRIES.COUNTRY_ID%TYPE;
 v_name COUNTRIES.COUNTRY_NAME%TYPE;

BEGIN
    v_cid := '&Enter_Country_ID';
    SELECT country_name
    INTO v_name
    FROM COUNTRIES
    WHERE country_id = v_cid;

    IF v_cid IN ('US','DE', 'JP') THEN
    DBMS_OUTPUT.PUT_LINE('Name: ' || v_name || ' - Developed Country' );
    ELSIF v_cid IN ('IN', 'CN', 'BR') THEN
    DBMS_OUTPUT.PUT_LINE('Name: ' || v_name || ' - Emerging Economy Country' );
    ELSE
    DBMS_OUTPUT.PUT_LINE('Name: ' || v_name || ' - Developing Country' );
    END IF;

EXCEPTION
    WHEN NO_DATA_FOUND THEN
        DBMS_OUTPUT.PUT_LINE('No country found with ID: ' || v_cid);
END;
/
