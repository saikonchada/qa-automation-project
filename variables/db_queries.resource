*** Variables ***
${DB_MODULE}                 sqlite3
${QUERY_USER_NAME_BY_ID}     SELECT name FROM users WHERE id = ?
${QUERY_COUNT_BY_STATUS}     SELECT COUNT(*) FROM users WHERE status = ?
${QUERY_ALL_USERS}           SELECT * FROM users
