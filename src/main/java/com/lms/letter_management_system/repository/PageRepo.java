/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.lms.letter_management_system.repository;

import org.springframework.data.jdbc.repository.query.Query;
import org.springframework.data.repository.CrudRepository;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;
import com.lms.letter_management_system.model.Page;
import com.lms.letter_management_system.dto.GetPagesDTO;

/**
 *
 * @author rusir
 */
@Repository
public interface PageRepo extends CrudRepository<Page, Integer> {

    @Query("""
            WITH RECURSIVE p AS (
                SELECT p.id, p.parent
                FROM pages p
                JOIN users u ON u.id = :uid
                JOIN user_type ut ON ut.id = u.user_type
                WHERE CAST(ut.pages AS jsonb) @> jsonb_build_array(p.id)

                UNION

                SELECT pp.id, pp.parent
                FROM pages pp
                JOIN p ON pp.id = p.parent
            )

            SELECT CAST(COALESCE(jsonb_agg(
                jsonb_build_object(
                    'name', l1.name,
                    'url', l1.url,
                    'icon', COALESCE(l1.icon, ''),
                    'odr', COALESCE(l1.odr, 10000),
                    'pages', (
                        SELECT jsonb_agg(
                            jsonb_build_object(
                                'name', l2.name,
                                'url', l2.url,
                                'icon', l2.icon,
                                'odr', COALESCE(l2.odr, 10000),
                                'pages', (
                                    SELECT jsonb_agg(
                                        jsonb_build_object(
                                            'name', l3.name,
                                            'url', l3.url,
                                            'icon', l3.icon,
                                            'odr', COALESCE(l3.odr, 10000)
                                        )
                                    )
                                    FROM pages l3
                                    WHERE l3.level = 3
                                      AND l3.parent = l2.id
                                      AND l3.status = 'active'
                                      AND l3.id IN (SELECT id FROM p)
                                )
                            )
                        )
                        FROM pages l2
                        WHERE l2.level = 2
                          AND l2.parent = l1.id
                          AND l2.status = 'active'
                          AND l2.id IN (SELECT id FROM p)
                    )
                )
            ), CAST('[]' AS jsonb)) AS text) AS pages
            FROM pages l1
            WHERE l1.level = 1
              AND l1.status = 'active'
              AND l1.id IN (SELECT id FROM p)
            """)
    String getAllPages(@Param("uid") Integer uid);

    @Query("""
            SELECT u.id, u.name, CAST((
                SELECT jsonb_agg(jsonb_build_object(
                    'odr', p.odr, 'id', p.id, 'parent', p.parent, 'name', p.name,
                    'level', p.level, 'url', p.url,
                    'state', jsonb_build_object('selected', CAST(u.pages AS jsonb) @> jsonb_build_array(p.id))
                ))
                FROM pages p
            ) AS text) AS all_page
            FROM user_type u
            WHERE u.id = :utid
            """)
    GetPagesDTO getSelectedPage(@Param("utid") Integer utid);

    @Query("""
            SELECT CAST(jsonb_agg(jsonb_build_object(
                'odr', odr, 'id', id, 'parent', parent, 'name', name, 'level', level, 'url', url
            )) AS text) AS all_page
            FROM pages
            """)
    GetPagesDTO getPage();
}
