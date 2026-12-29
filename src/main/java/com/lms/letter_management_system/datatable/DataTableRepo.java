package com.lms.letter_management_system.datatable;

import java.util.ArrayList;
import java.util.List;
import java.util.StringJoiner;

import org.springframework.jdbc.core.BeanPropertyRowMapper;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Component;

@Component
public class DataTableRepo<T> {

    private final JdbcTemplate jdbc;

    public DataTableRepo(JdbcTemplate jdbc) {
        this.jdbc = jdbc;
    }

    public DataTablesResponse<T> getData(Class<T> rowType, DataTableRequest request,
            String query, int columnCount) {
        String source = " FROM (" + query + ") AS result";
        long total = jdbc.queryForObject("SELECT COUNT(*)" + source, Long.class);

        List<Object> parameters = new ArrayList<>();
        String where = "";
        String search = request.getSearch() == null ? null : request.getSearch().getValue();
        if (search != null && !search.isEmpty()) {
            where = " WHERE CAST(result AS text) ILIKE ? ESCAPE '!'";
            parameters.add("%" + search.replace("!", "!!").replace("%", "!%").replace("_", "!_") + "%");
        }
        long filtered = where.isEmpty() ? total
                : jdbc.queryForObject("SELECT COUNT(*)" + source + where, Long.class, parameters.toArray());

        StringJoiner sort = new StringJoiner(", ", " ORDER BY ", "");
        sort.setEmptyValue(" ORDER BY 1 DESC");
        if (request.getOrder() != null) {
            for (DataTableRequest.Order order : request.getOrder()) {
                if (order.getColumn() >= 0 && order.getColumn() < columnCount) {
                    String direction = "asc".equalsIgnoreCase(order.getDir()) ? " ASC" : " DESC";
                    sort.add((order.getColumn() + 1) + direction);
                }
            }
        }

        parameters.add(request.getLength() == -1 ? total : Math.max(0, request.getLength()));
        parameters.add(Math.max(0, request.getStart()));
        List<T> rows = jdbc.query("SELECT result.*" + source + where + sort + " LIMIT ? OFFSET ?",
                new BeanPropertyRowMapper<>(rowType), parameters.toArray());
        return new DataTablesResponse<>(request.getDraw(), total, filtered, rows);
    }
}
