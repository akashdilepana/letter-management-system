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

    // @Query("WITH RECURSIVE pgs AS (SELECT j.page FROM `user_type` ut CROSS JOIN
    // JSON_TABLE(ut.`pages`, '$[*]' COLUMNS (`page` INT PATH '$[0]'))j WHERE
    // ut.`id`= (SELECT `user_type` FROM `users` WHERE `id`=:uid)), p AS (SELECT
    // `id`,`parent` FROM `pages` WHERE id IN (SELECT page FROM pgs) UNION SELECT
    // pp.`id`,pp.`parent` FROM `pages` pp JOIN p ON pp.`id`=p.parent) "
    // + "SELECT
    // JSON_ARRAYAGG(JSON_OBJECT('name',`name`,'url',`url`,'icon',IFNULL(`icon`,''),'odr',IFNULL(`odr`,10000),'pages',(SELECT
    // JSON_ARRAYAGG(JSON_OBJECT('name',`name`,'url',`url`,'icon',`icon`,'odr',IFNULL(`odr`,10000),'pages',(SELECT
    // JSON_ARRAYAGG(JSON_OBJECT('name',`name`,'url',`url`,'icon',`icon`,'odr',IFNULL(`odr`,10000)))
    // FROM `pages` l3 WHERE `level`=3 AND `parent`=l2.id AND l3.`status`='active'
    // AND l3.`id` IN (SELECT id FROM p)))) FROM `pages` l2 WHERE `level`=2 AND
    // `parent`=l1.`id` AND l2.`status`='active' AND l2.`id` IN (SELECT id FROM
    // p)))) AS pages FROM `pages` l1 WHERE `level`=1 AND `status`='active' AND
    // l1.`id` IN (SELECT id FROM p)")
    // String getAllPages(@Param("uid") String uid);

    @Query("""
            WITH RECURSIVE p AS (
                SELECT p.id, p.parent
                FROM pages p
                WHERE JSON_CONTAINS(
                    (
                        SELECT ut.pages
                        FROM user_type ut
                        WHERE ut.id = (
                            SELECT u.user_type
                            FROM users u
                            WHERE u.id = :uid
                        )
                    ),
                    CAST(p.id AS JSON)
                )

                UNION

                SELECT pp.id, pp.parent
                FROM pages pp
                JOIN p ON pp.id = p.parent
            )

            SELECT JSON_ARRAYAGG(
                JSON_OBJECT(
                    'name', l1.name,
                    'url', l1.url,
                    'icon', IFNULL(l1.icon, ''),
                    'odr', IFNULL(l1.odr, 10000),
                    'pages', (
                        SELECT JSON_ARRAYAGG(
                            JSON_OBJECT(
                                'name', l2.name,
                                'url', l2.url,
                                'icon', l2.icon,
                                'odr', IFNULL(l2.odr, 10000),
                                'pages', (
                                    SELECT JSON_ARRAYAGG(
                                        JSON_OBJECT(
                                            'name', l3.name,
                                            'url', l3.url,
                                            'icon', l3.icon,
                                            'odr', IFNULL(l3.odr, 10000)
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
            ) AS pages
            FROM pages l1
            WHERE l1.level = 1
              AND l1.status = 'active'
              AND l1.id IN (SELECT id FROM p)
            """)
    String getAllPages(@Param("uid") String uid);

    @Query("""
            SELECT
                u.id,
                u.name,
                (
                    SELECT JSON_ARRAYAGG(
                        JSON_OBJECT(
                            'odr', p.odr,
                            'id', p.id,
                            'parent', p.parent,
                            'name', p.name,
                            'level', p.level,
                            'url', p.url,
                            'state', JSON_OBJECT(
                                'selected',
                                IF(
                                    JSON_CONTAINS(
                                        u.pages,
                                        CAST(p.id AS JSON)
                                    ),
                                    TRUE,
                                    FALSE
                                )
                            )
                        )
                    )
                    FROM pages p
                ) AS all_page
            FROM user_type u
            WHERE u.id = :utid
            """)
    GetPagesDTO getSelectedPage(@Param("utid") Integer utid);

    @Query("SELECT (SELECT JSON_ARRAYAGG(JSON_OBJECT('odr',`odr`,'id',`id`,'parent',`parent`,'name',`name`,'level',`level`,'url',`url`))FROM `pages`)as `all_page`")
    GetPagesDTO getPage();

    // @Query("SELECT `id`,`name`,(SELECT JSON_ARRAYAGG(JSON_OBJECT(
    // 'odr',`odr`,'id',`id`,'parent',`parent`,'name',`name`,'level',`level`,'url',`url`,'state',JSON_OBJECT('selected',IF(a.access
    // IS NULL,CAST(FALSE AS JSON),CAST(TRUE AS JSON))))) FROM `pages` p LEFT JOIN
    // (SELECT j.* FROM `user_type` t CROSS JOIN JSON_TABLE(t.`pages`,'$[*]'
    // COLUMNS(`access` INT path '$[0]'))j WHERE t.`id`=:utid)a ON p.id=a.access)AS
    // `all_page` FROM `user_type` u WHERE id =:utid")
    // GetPagesDTO getSelectedPage(@Param("utid") Integer utid);
}
