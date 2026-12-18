<%@ page pageEncoding="UTF-8" %>
<script type="text/javascript" src="files/jquery/js/jquery.min.js"></script>
<script type="text/javascript" src="files/js/popper.min.js"></script>
<script type="text/javascript" src="files/bootstrap/js/bootstrap.min.js"></script>
<script type="text/javascript" src="files/js/jquery.slimscroll.js"></script>
<script src="files/js/jquery.mCustomScrollbar.concat.min.js" type="text/javascript"></script>
<script type="text/javascript" src="files/js/script.js"></script>
<script>

    fetch('pages')
            .then(response => response.json())
            .then(pages_l1 => {
                pages_l1.sort((a, b) => (a.odr > b.odr) ? 1 : ((b.odr > a.odr) ? -1 : 0));
                for (var i = 0; i < pages_l1.length; i++) {
                    if (pages_l1[i].url) {
                        let l1_menu = createMenu(pages_l1[i]);
                        $('#navpages').append(l1_menu);
                    } else {
                        let l1_menu = createMenu(pages_l1[i], true);
                        let pages_l2 = pages_l1[i].pages;
                        pages_l2.sort((a, b) => (a.odr > b.odr) ? 1 : ((b.odr > a.odr) ? -1 : 0));

                        let ul = document.createElement('ul');
                        $(ul).addClass('pcoded-submenu');

                        for (var j = 0; j < pages_l2.length; j++) {
                            if (pages_l2[j].url) {
                                let l2_menu = createMenu(pages_l2[j]);
                                $(ul).append(l2_menu);
                            } else {
                                let l2_menu = createMenu(pages_l2[j], true);
                                let pages_l3 = pages_l2[j].pages;
                                pages_l3.sort((a, b) => (a.odr > b.odr) ? 1 : ((b.odr > a.odr) ? -1 : 0));

                                let ul3 = document.createElement('ul');
                                $(ul3).addClass('pcoded-submenu');
                                for (var k = 0; k < pages_l3.length; k++) {
                                    let l3_menu = createMenu(pages_l3[k]);
                                    $(ul3).append(l3_menu);
                                }
                                $(l2_menu).append(ul3);
                                $(ul).append(l2_menu);
                            }
                        }
                        $(l1_menu).append(ul);
                        $('#navpages').append(l1_menu);
                    }
                }
                initFrostSidebar();
                finishPageBoot();
            })
            .catch((err) => {
                console.log(err);
                initFrostSidebar();
                finishPageBoot();
            });

    function initFrostSidebar() {
        $('.pcoded-item').find('li').removeClass('active open');
        let spt = $(location).attr('pathname').toString().split("/");
        let currentPage = spt[spt.length - 1] + $(location).attr('search');
        let $matched = $('#navpages a[href="' + currentPage + '"]');

        if ($matched.length === 0 && (currentPage === 'index' || currentPage === '')) {
            $matched = $('#navpages a[href="index"], #navpages a[href="dashboard"]').first();
        }

        $matched.parent().addClass('active');
        $matched.parents('.pcoded-hasmenu').addClass('active open');
        $matched.parents('.pcoded-submenu').show();

        $('#navpages').off('click', '.pcoded-hasmenu > a').on('click', '.pcoded-hasmenu > a', function (e) {
            e.preventDefault();
            let $li = $(this).parent('.pcoded-hasmenu');
            let $sub = $li.children('.pcoded-submenu');
            if ($li.hasClass('open')) {
                $li.removeClass('open');
                $sub.slideUp(180);
            } else {
                $li.siblings('.pcoded-hasmenu.open').removeClass('open').children('.pcoded-submenu').slideUp(180);
                $li.addClass('open');
                $sub.slideDown(200);
            }
        });
    }

    function finishPageBoot() {
        $(function () {
            $('[data-toggle="tooltip"]').tooltip();
        });
        $('.theme-loader').fadeOut('slow', function () {
            $(this).remove();
        });
    }

    function createMenu(data, sub = false) {
        let a = document.createElement('a');
        if (data.url) {
            $(a).attr('href', data.url);
        } else {
            $(a).attr('href', 'javascript:void(0)');
        }

        let span1 = document.createElement('span');
        $(span1).addClass('pcoded-micon');
        let icon = document.createElement('i');
        let iconClass = data.icon ? String(data.icon).trim() : 'feather icon-circle';
        // Font Awesome 4 needs the base `fa` class in addition to names such as `fa-user`.
        if (/^fa-[\w-]+$/.test(iconClass)) {
            iconClass = 'fa ' + iconClass;
        }
        icon.className = iconClass;
        span1.appendChild(icon);
        $(a).append(span1);

        let span2 = document.createElement('span');
        $(span2).addClass('pcoded-mtext');
        $(span2).html(data.name);
        $(a).append(span2);

        let li = document.createElement('li');

        if (sub) {
            $(li).addClass('pcoded-hasmenu');
            let caret = document.createElement('span');
            $(caret).addClass('frost-nav-caret').html('<i class="feather icon-chevron-right"></i>');
            $(a).append(caret);
        }
        $(li).append(a);
        return li;
    }

    function loadDiv(card) {
        var $this = $(card);
        $this.addClass("div-load");
        $this.append('<div class="div-loader"><i class="loader2"></div>');
    }
    function finishLoadDiv(card) {
        var $this = $(card);
        $this.children(".div-loader").remove();
        $this.removeClass("div-load");
    }

    // Mobile sidebar drawer controls
    $('#frostMobileToggle').on('click', function () {
        $('body').toggleClass('frost-sidebar-open');
    });
    $('#frostSidebarClose, #frostSidebarBackdrop').on('click', function () {
        $('body').removeClass('frost-sidebar-open');
    });

    // Top search pill: live-filters active DataTable on table pages, or sidebar items elsewhere
    $('#frostTopSearch').on('input', function () {
        let q = $(this).val();
        if ($.fn && $.fn.DataTable) {
            let tables = $.fn.DataTable.tables({ api: true });
            if (tables && tables.length > 0) {
                tables.search(q).draw();
                return;
            }
        }
        let needle = q.trim().toLowerCase();
        $('#navpages > li').each(function () {
            let text = $(this).text().toLowerCase();
            $(this).toggle(!needle || text.indexOf(needle) !== -1);
        });
    });

    $('#searchBar').on('keypress', function (e) {
        let txt = $(this).val();
        if (e.which === 13) {
            window.location.href = 'search?txt=' + txt;
        }
    });

</script>
