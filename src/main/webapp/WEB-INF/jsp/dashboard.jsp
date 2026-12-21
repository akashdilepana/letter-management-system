<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>RDA - LMS | Dashboard</title>
        <%@include file="JSPF/header.jsp" %>
    </head>

    <body>
        <%@include file="JSPF/loader.jsp" %>
        <div id="pcoded" class="pcoded">
            <div class="pcoded-overlay-box"></div>
            <div class="pcoded-container navbar-wrapper">
                <%@include file="JSPF/navbar.jsp"%>
                <div class="pcoded-main-container">
                    <div class="pcoded-wrapper">
                        <%@include file="JSPF/sidenav.jsp"%>
                        <div class="pcoded-content">
                            <div class="pcoded-inner-content">
                                <div class="main-body">
                                    <div class="page-wrapper">
                                        <div class="page-body">

                                            <div class="container-fluid px-0">
                                                <!-- Executive Page Header -->
                                                <div class="corp-page-header">
                                                    <div>
                                                        <h1 class="corp-page-title">Letter Management Dashboard</h1>
                                                        <p class="corp-page-subtitle">
                                                            <span id="frostGreetingPrefix">Good Morning</span>, <%=session.getAttribute("username") != null ? session.getAttribute("username") : "User"%> &mdash; overview of RDA correspondence and reply status.
                                                        </p>
                                                    </div>
                                                    <div>
                                                        <a href="<%=request.getContextPath()%>/letters" class="btn btn-primary">
                                                            <i class="feather icon-plus"></i>
                                                            <span>Register Letter</span>
                                                        </a>
                                                    </div>
                                                </div>

                                                <!-- 4 Muted Corporate KPI Cards -->
                                                <div class="row mb-4">
                                                    <div class="col-sm-6 col-xl-3 mb-3 mb-xl-0">
                                                        <div class="corp-kpi-card kpi-tint-blue">
                                                            <span class="corp-kpi-icon icon-blue">
                                                                <i class="feather icon-mail"></i>
                                                            </span>
                                                            <p class="corp-kpi-label">All Letters</p>
                                                            <h2 class="corp-kpi-value" id="allLettersCount">—</h2>
                                                            <span class="corp-kpi-meta">Total registered</span>
                                                        </div>
                                                    </div>

                                                    <div class="col-sm-6 col-xl-3 mb-3 mb-xl-0">
                                                        <div class="corp-kpi-card kpi-tint-green">
                                                            <span class="corp-kpi-icon icon-green">
                                                                <i class="feather icon-check-circle"></i>
                                                            </span>
                                                            <p class="corp-kpi-label">Replied Letters</p>
                                                            <h2 class="corp-kpi-value" id="repliedLettersCount">—</h2>
                                                            <span class="corp-kpi-meta">Completed responses</span>
                                                        </div>
                                                    </div>

                                                    <div class="col-sm-6 col-xl-3 mb-3 mb-sm-0">
                                                        <div class="corp-kpi-card kpi-tint-amber">
                                                            <span class="corp-kpi-icon icon-amber">
                                                                <i class="feather icon-clock"></i>
                                                            </span>
                                                            <p class="corp-kpi-label">Not Replied</p>
                                                            <h2 class="corp-kpi-value" id="notRepliedLettersCount">—</h2>
                                                            <span class="corp-kpi-meta">Pending follow-up</span>
                                                        </div>
                                                    </div>

                                                    <div class="col-sm-6 col-xl-3">
                                                        <div class="corp-kpi-card kpi-tint-slate">
                                                            <span class="corp-kpi-icon icon-slate">
                                                                <i class="feather icon-bar-chart-2"></i>
                                                            </span>
                                                            <p class="corp-kpi-label">Reply Rate</p>
                                                            <h2 class="corp-kpi-value" id="replyRateValue">—</h2>
                                                            <span class="corp-kpi-meta">Overall completion</span>
                                                        </div>
                                                    </div>
                                                </div>

                                                <!-- Main Analytics Row -->
                                                <div class="row">
                                                    <div class="col-xl-8 mb-4">
                                                        <div class="card mb-0">
                                                            <div class="card-header flex-wrap">
                                                                <div>
                                                                    <h5 class="mb-0">Letter Activity</h5>
                                                                    <p class="frost-card-sub">Incoming correspondence and reply completion trends</p>
                                                                </div>
                                                                <div class="d-flex align-items-center" style="gap: 10px;">
                                                                    <div class="frost-pill-tabs" role="tablist" aria-label="Chart time range">
                                                                        <button type="button" class="frost-pill-tab active" data-period="day">Day</button>
                                                                        <button type="button" class="frost-pill-tab" data-period="week">Week</button>
                                                                        <button type="button" class="frost-pill-tab" data-period="month">Month</button>
                                                                    </div>
                                                                    <select id="letterChartPeriod" class="form-control d-none" aria-label="Chart time range">
                                                                        <option value="day">Day</option>
                                                                        <option value="week">Week</option>
                                                                        <option value="month">Month</option>
                                                                    </select>
                                                                </div>
                                                            </div>
                                                            <div class="card-body">
                                                                <div class="frost-chart-stage">
                                                                    <canvas id="letterActivityChart" aria-label="Letters by reply status" role="img"></canvas>
                                                                </div>
                                                            </div>
                                                        </div>
                                                    </div>

                                                    <div class="col-xl-4 mb-4">
                                                        <div class="card h-100 mb-0">
                                                            <div class="card-header">
                                                                <div>
                                                                    <h5 class="mb-0">Quick Actions</h5>
                                                                    <p class="frost-card-sub">Workspace shortcuts</p>
                                                                </div>
                                                            </div>
                                                            <div class="card-body">
                                                                <div class="frost-quick-list">
                                                                    <a href="<%=request.getContextPath()%>/letters" id="addLetterBtn" class="frost-quick-item">
                                                                        <span class="frost-quick-icon qa-purple">
                                                                            <i class="feather icon-plus-square"></i>
                                                                        </span>
                                                                        <div class="frost-quick-text">
                                                                            <div class="frost-quick-title">Add New Letter</div>
                                                                            <div class="frost-quick-desc">Register incoming correspondence</div>
                                                                        </div>
                                                                        <i class="feather icon-chevron-right frost-quick-arrow"></i>
                                                                    </a>

                                                                    <a href="<%=request.getContextPath()%>/letters" class="frost-quick-item">
                                                                        <span class="frost-quick-icon qa-blue">
                                                                            <i class="feather icon-inbox"></i>
                                                                        </span>
                                                                        <div class="frost-quick-text">
                                                                            <div class="frost-quick-title">Letters Register</div>
                                                                            <div class="frost-quick-desc">Search &amp; update reply status</div>
                                                                        </div>
                                                                        <i class="feather icon-chevron-right frost-quick-arrow"></i>
                                                                    </a>

                                                                    <a href="<%=request.getContextPath()%>/topLevelDesignation" class="frost-quick-item">
                                                                        <span class="frost-quick-icon qa-sky">
                                                                            <i class="feather icon-award"></i>
                                                                        </span>
                                                                        <div class="frost-quick-text">
                                                                            <div class="frost-quick-title">Top Designations</div>
                                                                            <div class="frost-quick-desc">Manage senders &amp; recipients</div>
                                                                        </div>
                                                                        <i class="feather icon-chevron-right frost-quick-arrow"></i>
                                                                    </a>

                                                                    <a href="<%=request.getContextPath()%>/divisionLevelDesignation" class="frost-quick-item">
                                                                        <span class="frost-quick-icon qa-teal">
                                                                            <i class="feather icon-briefcase"></i>
                                                                        </span>
                                                                        <div class="frost-quick-text">
                                                                            <div class="frost-quick-title">Division Designations</div>
                                                                            <div class="frost-quick-desc">Manage action-by divisions</div>
                                                                        </div>
                                                                        <i class="feather icon-chevron-right frost-quick-arrow"></i>
                                                                    </a>
                                                                </div>
                                                            </div>
                                                        </div>
                                                    </div>
                                                </div>

                                                <!-- Bottom Row: Reply Progress Bars + Register Overview -->
                                                <div class="row align-items-stretch">
                                                    <div class="col-xl-5 mb-4 mb-xl-0">
                                                        <div class="card h-100 mb-0">
                                                            <div class="card-header">
                                                                <div>
                                                                    <h5 class="mb-0">Correspondence Progress</h5>
                                                                    <p class="frost-card-sub">Reply completion breakdown</p>
                                                                </div>
                                                            </div>
                                                            <div class="card-body">
                                                                <div class="corp-progress-list">
                                                                    <div class="corp-progress-item">
                                                                        <div class="corp-progress-head">
                                                                            <span>Replied Letters</span>
                                                                            <span class="corp-progress-val" id="donutRepliedText">—</span>
                                                                        </div>
                                                                        <div class="corp-progress-track">
                                                                            <div class="corp-progress-fill fill-green" id="barReplied" style="width: 0%;"></div>
                                                                        </div>
                                                                    </div>

                                                                    <div class="corp-progress-item">
                                                                        <div class="corp-progress-head">
                                                                            <span>Pending Reply</span>
                                                                            <span class="corp-progress-val" id="donutPendingText">—</span>
                                                                        </div>
                                                                        <div class="corp-progress-track">
                                                                            <div class="corp-progress-fill fill-amber" id="barPending" style="width: 0%;"></div>
                                                                        </div>
                                                                    </div>

                                                                    <div class="corp-progress-item">
                                                                        <div class="corp-progress-head">
                                                                            <span>Other / Informational</span>
                                                                            <span class="corp-progress-val" id="donutOtherText">—</span>
                                                                        </div>
                                                                        <div class="corp-progress-track">
                                                                            <div class="corp-progress-fill fill-blue" id="barOther" style="width: 0%;"></div>
                                                                        </div>
                                                                    </div>
                                                                </div>
                                                            </div>
                                                        </div>
                                                    </div>

                                                    <div class="col-xl-7">
                                                        <div class="frost-bottom-banner h-100">
                                                            <div class="frost-banner-left">
                                                                <span class="frost-banner-emblem">
                                                                    <i class="feather icon-file-text"></i>
                                                                </span>
                                                                <div>
                                                                    <h6 class="frost-banner-title">RDA Letters Register &amp; Document Tracking</h6>
                                                                    <p class="frost-banner-desc">Upload official letters, assign division action owners, and record timely replies.</p>
                                                                </div>
                                                            </div>
                                                            <a href="<%=request.getContextPath()%>/letters" class="btn frost-soft-cta">
                                                                <span>Open Letters Register</span>
                                                                <i class="feather icon-arrow-right"></i>
                                                            </a>
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>

                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
        <%@include file="JSPF/scripts.jsp" %>
        <script type="text/javascript" src="files/js/slimselect.js"></script>
        <script type="text/javascript" src="files/js/datatables.min.js"></script>
        <script type="text/javascript" src="files/js/sweetalert2.js"></script>
        <script type="text/javascript" src="files/js/func.js"></script>
        <script type="text/javascript" src="files/js/autoNumeric.js"></script>
        <script type="text/javascript" src="files/js/dataTables.responsive.min.js"></script>
        <script type="text/javascript" src="files/js/Chart.js"></script>
        <script>
            // Dynamic time-of-day greeting
            (function () {
                const hour = new Date().getHours();
                const prefix = hour < 12 ? 'Good Morning' : (hour < 17 ? 'Good Afternoon' : 'Good Evening');
                $('#frostGreetingPrefix').text(prefix);
            })();

            const dashboardBase = '<%=request.getContextPath()%>/dashboard';
            let letterActivityChart;

            fetch(dashboardBase + '/letter-stats')
                .then(response => {
                    if (!response.ok) throw new Error('Could not load letter counts.');
                    return response.json();
                })
                .then(counts => {
                    const all = Number(counts.allLetters) || 0;
                    const replied = Number(counts.repliedLetters) || 0;
                    const notReplied = Number(counts.notRepliedLetters) || 0;
                    const other = Math.max(0, all - replied - notReplied);
                    const tracked = replied + notReplied;
                    const rate = tracked > 0 ? Math.round((replied / tracked) * 100) : (all > 0 ? Math.round((replied / all) * 100) : 0);

                    $('#allLettersCount').text(counts.allLetters);
                    $('#repliedLettersCount').text(counts.repliedLetters);
                    $('#notRepliedLettersCount').text(counts.notRepliedLetters);
                    $('#replyRateValue').text(rate + '%');

                    const pctNum = v => all > 0 ? Math.round((v / all) * 100) : 0;
                    $('#donutRepliedText').text(replied + ' (' + pctNum(replied) + '%)');
                    $('#donutPendingText').text(notReplied + ' (' + pctNum(notReplied) + '%)');
                    $('#donutOtherText').text(other + ' (' + pctNum(other) + '%)');

                    $('#barReplied').css('width', pctNum(replied) + '%');
                    $('#barPending').css('width', pctNum(notReplied) + '%');
                    $('#barOther').css('width', pctNum(other) + '%');
                })
                .catch(error => console.error(error));

            function loadLetterChart(period) {
                fetch(dashboardBase + '/letter-chart?period=' + encodeURIComponent(period))
                    .then(response => {
                        if (!response.ok) throw new Error('Could not load the letter chart.');
                        return response.json();
                    })
                    .then(data => {
                        const canvas = document.getElementById('letterActivityChart');
                        const ctx = canvas.getContext('2d');
                        const isDensePeriod = (period === 'month' || period === 'day' || (data.labels && data.labels.length > 10));
                        const targetType = isDensePeriod ? 'line' : 'bar';

                        let datasets;
                        if (isDensePeriod) {
                            const blueGrad = ctx.createLinearGradient(0, 0, 0, 270);
                            blueGrad.addColorStop(0, 'rgba(30, 64, 175, 0.22)');
                            blueGrad.addColorStop(1, 'rgba(30, 64, 175, 0.01)');

                            const greenGrad = ctx.createLinearGradient(0, 0, 0, 270);
                            greenGrad.addColorStop(0, 'rgba(4, 120, 87, 0.18)');
                            greenGrad.addColorStop(1, 'rgba(4, 120, 87, 0.01)');

                            const amberGrad = ctx.createLinearGradient(0, 0, 0, 270);
                            amberGrad.addColorStop(0, 'rgba(217, 119, 6, 0.18)');
                            amberGrad.addColorStop(1, 'rgba(217, 119, 6, 0.01)');

                            const dynamicRadius = c => (Number(c.raw) > 0 ? 4 : 0);

                            datasets = [
                                {
                                    label: 'All Letters',
                                    data: data.allLetters,
                                    borderColor: '#1e40af',
                                    backgroundColor: blueGrad,
                                    borderWidth: 2.2,
                                    fill: true,
                                    tension: 0.35,
                                    cubicInterpolationMode: 'monotone',
                                    pointRadius: dynamicRadius,
                                    pointHoverRadius: 6,
                                    pointBackgroundColor: '#ffffff',
                                    pointBorderColor: '#1e40af',
                                    pointBorderWidth: 2
                                },
                                {
                                    label: 'Replied',
                                    data: data.repliedLetters,
                                    borderColor: '#059669',
                                    backgroundColor: greenGrad,
                                    borderWidth: 2.2,
                                    fill: true,
                                    tension: 0.35,
                                    cubicInterpolationMode: 'monotone',
                                    pointRadius: dynamicRadius,
                                    pointHoverRadius: 6,
                                    pointBackgroundColor: '#ffffff',
                                    pointBorderColor: '#059669',
                                    pointBorderWidth: 2
                                },
                                {
                                    label: 'Not Replied',
                                    data: data.notRepliedLetters,
                                    borderColor: '#d97706',
                                    backgroundColor: amberGrad,
                                    borderWidth: 2.2,
                                    fill: true,
                                    tension: 0.35,
                                    cubicInterpolationMode: 'monotone',
                                    pointRadius: dynamicRadius,
                                    pointHoverRadius: 6,
                                    pointBackgroundColor: '#ffffff',
                                    pointBorderColor: '#d97706',
                                    pointBorderWidth: 2
                                }
                            ];
                        } else {
                            datasets = [
                                {
                                    label: 'All Letters',
                                    data: data.allLetters,
                                    backgroundColor: '#1e40af',
                                    hoverBackgroundColor: '#1e3a8a',
                                    borderRadius: 4,
                                    borderSkipped: false,
                                    barPercentage: 0.72,
                                    categoryPercentage: 0.68,
                                    maxBarThickness: 26
                                },
                                {
                                    label: 'Replied',
                                    data: data.repliedLetters,
                                    backgroundColor: '#059669',
                                    hoverBackgroundColor: '#047857',
                                    borderRadius: 4,
                                    borderSkipped: false,
                                    barPercentage: 0.72,
                                    categoryPercentage: 0.68,
                                    maxBarThickness: 26
                                },
                                {
                                    label: 'Not Replied',
                                    data: data.notRepliedLetters,
                                    backgroundColor: '#d97706',
                                    hoverBackgroundColor: '#b45309',
                                    borderRadius: 4,
                                    borderSkipped: false,
                                    barPercentage: 0.72,
                                    categoryPercentage: 0.68,
                                    maxBarThickness: 26
                                }
                            ];
                        }

                        const chartData = {
                            labels: data.labels,
                            datasets: datasets
                        };

                        const chartOptions = {
                            responsive: true,
                            maintainAspectRatio: false,
                            interaction: {
                                mode: 'index',
                                intersect: false
                            },
                            plugins: {
                                legend: {
                                    position: 'top',
                                    align: 'end',
                                    labels: {
                                        usePointStyle: true,
                                        pointStyle: 'rectRounded',
                                        padding: 16,
                                        color: '#334155',
                                        font: {
                                            family: "'Inter', sans-serif",
                                            size: 12,
                                            weight: '600'
                                        }
                                    }
                                },
                                tooltip: {
                                    backgroundColor: '#0f172a',
                                    titleColor: '#ffffff',
                                    bodyColor: '#e2e8f0',
                                    padding: 10,
                                    cornerRadius: 6,
                                    boxPadding: 4,
                                    callbacks: {
                                        title: function (items) {
                                            if (!items || !items.length) return '';
                                            const lbl = items[0].label;
                                            return period === 'month' ? ('Day ' + lbl) : lbl;
                                        }
                                    }
                                }
                            },
                            scales: {
                                x: {
                                    grid: { display: false },
                                    ticks: {
                                        maxRotation: 0,
                                        autoSkip: true,
                                        maxTicksLimit: period === 'month' ? 16 : 12,
                                        color: '#64748b',
                                        font: {
                                            family: "'Inter', sans-serif",
                                            size: 11,
                                            weight: '500'
                                        }
                                    }
                                },
                                y: {
                                    beginAtZero: true,
                                    suggestedMax: 4,
                                    grid: {
                                        color: '#e2e8f0',
                                        drawBorder: false
                                    },
                                    ticks: {
                                        precision: 0,
                                        color: '#64748b',
                                        font: {
                                            family: "'Inter', sans-serif",
                                            size: 11,
                                            weight: '500'
                                        }
                                    }
                                }
                            }
                        };

                        if (letterActivityChart && letterActivityChart.config.type === targetType) {
                            letterActivityChart.data = chartData;
                            letterActivityChart.options = chartOptions;
                            letterActivityChart.update();
                        } else {
                            if (letterActivityChart) {
                                letterActivityChart.destroy();
                            }
                            letterActivityChart = new Chart(canvas, {
                                type: targetType,
                                data: chartData,
                                options: chartOptions
                            });
                        }
                    })
                    .catch(error => console.error(error));
            }

            loadLetterChart($('#letterChartPeriod').val());
            $('#letterChartPeriod').on('change', function () {
                $('.frost-pill-tab').removeClass('active');
                $('.frost-pill-tab[data-period="' + this.value + '"]').addClass('active');
                loadLetterChart(this.value);
            });
            $('.frost-pill-tab').on('click', function () {
                const period = $(this).data('period');
                $('#letterChartPeriod').val(period).trigger('change');
            });

            fetch('dashboard/new-emp')
                    .then(res => res.json())
                    .then(data => {
                        if (data && Array.isArray(data)) {
                            $('#newEmpWelcome').html('');
                            data.forEach(emp => {
                                const temp = '<div class="d-flex align-items-center mb-3">'
                                        + '<div class="bg-info text-white rounded-circle d-flex align-items-center justify-content-center" style="width:50px; height:50px;">'
                                        + '</div>'
                                        + '<div class="ml-3">'
                                        + '<strong>' + emp.name + '</strong><br>'
                                        + emp.designation + ' - ' + emp.department + '<br>'
                                        + '<small>Joined Date: ' + emp.entDate + '</small>'
                                        + '</div>'
                                        + '</div>'
                                $('#newEmpWelcome').append(temp);
                            });
                        }
                    })
                    .catch(error => {
                        console.error('Error fetching new employees:', error);
                    });

            $('#savebtn').click(function () {
                if ($('#idea').val().trim() === '') {
                    Swal.fire("Empty Idea!", "Please Enter a Valid Idea!", "warning");
                    return;
                }
                if ($('#empNo').val().trim() === '') {
                    Swal.fire("Empty Employee No!", "Please Enter a Valid Employee No!", "warning");
                    return;
                }

                const formData = new FormData();
                formData.append('idea', $('#idea').val().trim());
                formData.append('empNo', $('#empNo').val().trim());
                Swal.fire({
                    title: 'Are you sure?',
                    text: "Your Idea Will be save !",
                    icon: 'warning',
                    showCancelButton: true,
                    confirmButtonColor: '#173a5e',
                    cancelButtonColor: '#64748b',
                    confirmButtonText: 'Yes, Continue!',
                    showLoaderOnConfirm: true,
                    searchHighlight: true,
                    preConfirm: () => {
                        return fetch('dashboard/save-idea', {
                            method: 'post',
                            body: formData
                        }).then(response => {
                            if (!response.ok) {
                                throw new Error(response.statusText);
                            }
                            return response.json();
                        }).catch(error => {
                            Swal.showValidationMessage('Request failed:' + error);
                        });
                    },
                    allowOutsideClick: () => !Swal.isLoading()

                }).then((result) => {
                    if (result.value) {
                        if (result.value.status !== 200) {
                            Swal.fire('Error!', result.value.msg, 'error');
                        } else {
                            Swal.fire('Successfull!', 'Your Idea has been updated.', 'success');
                            $('#formSection').find('input[type!=search]').val('')
                        }
                    }
                });
            });
        </script>
    </body>
</html>
