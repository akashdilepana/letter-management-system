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
                                                <!-- Top Frosted Hero Panel with Nested KPI Cards -->
                                                <div class="frost-hero-panel">
                                                    <div class="frost-hero-top">
                                                        <div>
                                                            <h1 class="frost-hero-greeting">
                                                                <span id="frostGreetingPrefix">Good Morning</span>, <%=session.getAttribute("username") != null ? session.getAttribute("username") : "User"%>
                                                            </h1>
                                                            <p class="frost-hero-subtitle">Here's what's happening with your RDA letter correspondence and replies today.</p>
                                                        </div>
                                                        <div class="frost-hero-art" aria-hidden="true">
                                                            <svg width="138" height="92" viewBox="0 0 138 92" fill="none" xmlns="http://www.w3.org/2000/svg">
                                                                <defs>
                                                                    <linearGradient id="envBody" x1="16" y1="16" x2="122" y2="82" gradientUnits="userSpaceOnUse">
                                                                        <stop offset="0%" stop-color="#FFE0A3"/>
                                                                        <stop offset="100%" stop-color="#F5A64B"/>
                                                                    </linearGradient>
                                                                    <linearGradient id="envFlap" x1="22" y1="14" x2="112" y2="54" gradientUnits="userSpaceOnUse">
                                                                        <stop offset="0%" stop-color="#FFF0C8"/>
                                                                        <stop offset="100%" stop-color="#F8BA6A"/>
                                                                    </linearGradient>
                                                                    <linearGradient id="badgeBlue" x1="94" y1="6" x2="128" y2="40" gradientUnits="userSpaceOnUse">
                                                                        <stop offset="0%" stop-color="#5A9BFF"/>
                                                                        <stop offset="100%" stop-color="#2563EB"/>
                                                                    </linearGradient>
                                                                </defs>
                                                                <ellipse cx="68" cy="84" rx="50" ry="7" fill="#3B82F6" fill-opacity="0.16"/>
                                                                <rect x="16" y="18" width="100" height="62" rx="14" fill="url(#envBody)"/>
                                                                <path d="M20 24L66 54L112 24" stroke="#D97724" stroke-opacity="0.28" stroke-width="3" stroke-linecap="round" stroke-linejoin="round"/>
                                                                <path d="M22 18H110C113.3 18 116 20.7 116 24V26L66 54L16 26V24C16 20.7 18.7 18 22 18Z" fill="url(#envFlap)"/>
                                                                <rect x="30" y="54" width="38" height="5" rx="2.5" fill="#FFFFFF" fill-opacity="0.65"/>
                                                                <rect x="30" y="63" width="24" height="4" rx="2" fill="#FFFFFF" fill-opacity="0.45"/>
                                                                <circle cx="111" cy="23" r="16" fill="url(#badgeBlue)"/>
                                                                <path d="M104.5 23.5L109 28L118 19" stroke="#FFFFFF" stroke-width="3" stroke-linecap="round" stroke-linejoin="round"/>
                                                            </svg>
                                                        </div>
                                                    </div>

                                                    <div class="row">
                                                        <div class="col-sm-6 col-xl-3 mb-3 mb-xl-0">
                                                            <div class="frost-kpi-card">
                                                                <div class="frost-kpi-row">
                                                                    <span class="frost-kpi-icon kpi-blue">
                                                                        <i class="feather icon-mail"></i>
                                                                    </span>
                                                                    <p class="frost-kpi-label">All Letters</p>
                                                                </div>
                                                                <h2 class="frost-kpi-value" id="allLettersCount">—</h2>
                                                                <span class="frost-kpi-meta meta-blue">
                                                                    <i class="feather icon-layers"></i> Total registered
                                                                </span>
                                                            </div>
                                                        </div>

                                                        <div class="col-sm-6 col-xl-3 mb-3 mb-xl-0">
                                                            <div class="frost-kpi-card">
                                                                <div class="frost-kpi-row">
                                                                    <span class="frost-kpi-icon kpi-green">
                                                                        <i class="feather icon-check-circle"></i>
                                                                    </span>
                                                                    <p class="frost-kpi-label">Replied Letters</p>
                                                                </div>
                                                                <h2 class="frost-kpi-value" id="repliedLettersCount">—</h2>
                                                                <span class="frost-kpi-meta meta-green">
                                                                    <i class="feather icon-arrow-up-right"></i> Completed replies
                                                                </span>
                                                            </div>
                                                        </div>

                                                        <div class="col-sm-6 col-xl-3 mb-3 mb-sm-0">
                                                            <div class="frost-kpi-card">
                                                                <div class="frost-kpi-row">
                                                                    <span class="frost-kpi-icon kpi-amber">
                                                                        <i class="feather icon-clock"></i>
                                                                    </span>
                                                                    <p class="frost-kpi-label">Not Replied</p>
                                                                </div>
                                                                <h2 class="frost-kpi-value" id="notRepliedLettersCount">—</h2>
                                                                <span class="frost-kpi-meta meta-amber">
                                                                    <i class="feather icon-alert-circle"></i> Pending follow-up
                                                                </span>
                                                            </div>
                                                        </div>

                                                        <div class="col-sm-6 col-xl-3">
                                                            <div class="frost-kpi-card">
                                                                <div class="frost-kpi-row">
                                                                    <span class="frost-kpi-icon kpi-indigo">
                                                                        <i class="feather icon-trending-up"></i>
                                                                    </span>
                                                                    <p class="frost-kpi-label">Reply Rate</p>
                                                                </div>
                                                                <h2 class="frost-kpi-value" id="replyRateValue">—</h2>
                                                                <span class="frost-kpi-meta meta-indigo">
                                                                    <i class="feather icon-activity"></i> Resolution progress
                                                                </span>
                                                            </div>
                                                        </div>
                                                    </div>
                                                </div>

                                                <!-- Main Bento Analytics Grid -->
                                                <div class="row">
                                                    <!-- Left Column: Letter Activity Chart -->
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

                                                    <!-- Right Column: Quick Actions -->
                                                    <div class="col-xl-4 mb-4">
                                                        <div class="card h-100 mb-0">
                                                            <div class="card-header">
                                                                <div>
                                                                    <h5 class="mb-0">Quick Actions</h5>
                                                                    <p class="frost-card-sub">Common workspace shortcuts</p>
                                                                </div>
                                                            </div>
                                                            <div class="card-body pt-3">
                                                                <div class="frost-quick-list">
                                                                    <a href="<%=request.getContextPath()%>/letters" id="addLetterBtn" class="frost-quick-item">
                                                                        <span class="frost-quick-icon qa-purple">
                                                                            <i class="feather icon-plus-circle"></i>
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
                                                                            <div class="frost-quick-desc">Browse &amp; update reply status</div>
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

                                                <!-- Bottom Bento Row: Status Breakdown + Portal Banner -->
                                                <div class="row align-items-stretch">
                                                    <div class="col-xl-5 mb-4 mb-xl-0">
                                                        <div class="card h-100 mb-0">
                                                            <div class="card-header">
                                                                <div>
                                                                    <h5 class="mb-0">Letter Status Overview</h5>
                                                                    <p class="frost-card-sub">Reply completion breakdown</p>
                                                                </div>
                                                            </div>
                                                            <div class="card-body d-flex align-items-center">
                                                                <div class="frost-donut-wrap w-100">
                                                                    <div class="frost-donut-chart-box">
                                                                        <canvas id="letterStatusDonut" aria-label="Reply status breakdown" role="img"></canvas>
                                                                        <div class="frost-donut-center">
                                                                            <span class="frost-donut-total" id="donutTotalCount">—</span>
                                                                            <span class="frost-donut-caption">Letters</span>
                                                                        </div>
                                                                    </div>
                                                                    <div class="frost-donut-legend">
                                                                        <div class="frost-legend-row">
                                                                            <span class="frost-legend-left">
                                                                                <span class="frost-legend-dot" style="background: #10b981;"></span>
                                                                                Replied
                                                                            </span>
                                                                            <span class="frost-legend-val" id="donutRepliedText">—</span>
                                                                        </div>
                                                                        <div class="frost-legend-row">
                                                                            <span class="frost-legend-left">
                                                                                <span class="frost-legend-dot" style="background: #f59e0b;"></span>
                                                                                Not Replied
                                                                            </span>
                                                                            <span class="frost-legend-val" id="donutPendingText">—</span>
                                                                        </div>
                                                                        <div class="frost-legend-row">
                                                                            <span class="frost-legend-left">
                                                                                <span class="frost-legend-dot" style="background: #3b82f6;"></span>
                                                                                Other / Info
                                                                            </span>
                                                                            <span class="frost-legend-val" id="donutOtherText">—</span>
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
                                                                    <h6 class="frost-banner-title">Keep Correspondence Up to Date</h6>
                                                                    <p class="frost-banner-desc">Upload official letters, assign division action owners, and record timely replies in the Letters Register.</p>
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
            let letterStatusDonut;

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

                    // Update Status Overview Donut
                    $('#donutTotalCount').text(all);
                    const pct = v => all > 0 ? Math.round((v / all) * 100) + '%' : '0%';
                    $('#donutRepliedText').text(replied + ' (' + pct(replied) + ')');
                    $('#donutPendingText').text(notReplied + ' (' + pct(notReplied) + ')');
                    $('#donutOtherText').text(other + ' (' + pct(other) + ')');

                    const donutCanvas = document.getElementById('letterStatusDonut');
                    if (donutCanvas) {
                        const hasData = (replied + notReplied + other) > 0;
                        const donutData = {
                            labels: hasData ? ['Replied', 'Not Replied', 'Other'] : ['No Data'],
                            datasets: [{
                                data: hasData ? [replied, notReplied, other] : [1],
                                backgroundColor: hasData ? ['#10b981', '#f59e0b', '#3b82f6'] : ['#dbeafe'],
                                borderWidth: 0,
                                hoverOffset: 4
                            }]
                        };
                        if (letterStatusDonut) {
                            letterStatusDonut.data = donutData;
                            letterStatusDonut.update();
                        } else {
                            letterStatusDonut = new Chart(donutCanvas, {
                                type: 'doughnut',
                                data: donutData,
                                options: {
                                    responsive: true,
                                    maintainAspectRatio: false,
                                    cutout: '72%',
                                    plugins: {
                                        legend: { display: false },
                                        tooltip: {
                                            enabled: hasData,
                                            backgroundColor: 'rgba(22, 35, 61, 0.92)',
                                            padding: 10,
                                            cornerRadius: 10
                                        }
                                    }
                                }
                            });
                        }
                    }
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
                            const blueGrad = ctx.createLinearGradient(0, 0, 0, 280);
                            blueGrad.addColorStop(0, 'rgba(59, 130, 246, 0.30)');
                            blueGrad.addColorStop(1, 'rgba(59, 130, 246, 0.01)');

                            const greenGrad = ctx.createLinearGradient(0, 0, 0, 280);
                            greenGrad.addColorStop(0, 'rgba(16, 185, 129, 0.24)');
                            greenGrad.addColorStop(1, 'rgba(16, 185, 129, 0.01)');

                            const amberGrad = ctx.createLinearGradient(0, 0, 0, 280);
                            amberGrad.addColorStop(0, 'rgba(245, 158, 11, 0.24)');
                            amberGrad.addColorStop(1, 'rgba(245, 158, 11, 0.01)');

                            const dynamicRadius = c => (Number(c.raw) > 0 ? 5 : 0);

                            datasets = [
                                {
                                    label: 'All Letters',
                                    data: data.allLetters,
                                    borderColor: '#3b82f6',
                                    backgroundColor: blueGrad,
                                    borderWidth: 2.8,
                                    fill: true,
                                    tension: 0.38,
                                    cubicInterpolationMode: 'monotone',
                                    pointRadius: dynamicRadius,
                                    pointHoverRadius: 7,
                                    pointBackgroundColor: '#ffffff',
                                    pointBorderColor: '#2563eb',
                                    pointBorderWidth: 2.5
                                },
                                {
                                    label: 'Replied',
                                    data: data.repliedLetters,
                                    borderColor: '#10b981',
                                    backgroundColor: greenGrad,
                                    borderWidth: 2.5,
                                    fill: true,
                                    tension: 0.38,
                                    cubicInterpolationMode: 'monotone',
                                    pointRadius: dynamicRadius,
                                    pointHoverRadius: 7,
                                    pointBackgroundColor: '#ffffff',
                                    pointBorderColor: '#059669',
                                    pointBorderWidth: 2.5
                                },
                                {
                                    label: 'Not Replied',
                                    data: data.notRepliedLetters,
                                    borderColor: '#f59e0b',
                                    backgroundColor: amberGrad,
                                    borderWidth: 2.5,
                                    fill: true,
                                    tension: 0.38,
                                    cubicInterpolationMode: 'monotone',
                                    pointRadius: dynamicRadius,
                                    pointHoverRadius: 7,
                                    pointBackgroundColor: '#ffffff',
                                    pointBorderColor: '#d97706',
                                    pointBorderWidth: 2.5
                                }
                            ];
                        } else {
                            datasets = [
                                {
                                    label: 'All Letters',
                                    data: data.allLetters,
                                    backgroundColor: 'rgba(59, 130, 246, 0.86)',
                                    hoverBackgroundColor: '#2563eb',
                                    borderRadius: 10,
                                    borderSkipped: false,
                                    barPercentage: 0.72,
                                    categoryPercentage: 0.68,
                                    maxBarThickness: 28
                                },
                                {
                                    label: 'Replied',
                                    data: data.repliedLetters,
                                    backgroundColor: 'rgba(16, 185, 129, 0.86)',
                                    hoverBackgroundColor: '#059669',
                                    borderRadius: 10,
                                    borderSkipped: false,
                                    barPercentage: 0.72,
                                    categoryPercentage: 0.68,
                                    maxBarThickness: 28
                                },
                                {
                                    label: 'Not Replied',
                                    data: data.notRepliedLetters,
                                    backgroundColor: 'rgba(245, 158, 11, 0.86)',
                                    hoverBackgroundColor: '#d97706',
                                    borderRadius: 10,
                                    borderSkipped: false,
                                    barPercentage: 0.72,
                                    categoryPercentage: 0.68,
                                    maxBarThickness: 28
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
                                        pointStyle: 'circle',
                                        padding: 18,
                                        color: '#475569',
                                        font: {
                                            family: "'Plus Jakarta Sans', sans-serif",
                                            size: 12,
                                            weight: '600'
                                        }
                                    }
                                },
                                tooltip: {
                                    backgroundColor: 'rgba(22, 35, 61, 0.94)',
                                    titleColor: '#ffffff',
                                    bodyColor: '#e2e8f0',
                                    padding: 12,
                                    cornerRadius: 12,
                                    boxPadding: 5,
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
                                        color: '#6c7f9e',
                                        font: {
                                            family: "'Plus Jakarta Sans', sans-serif",
                                            size: 12,
                                            weight: '600'
                                        }
                                    }
                                },
                                y: {
                                    beginAtZero: true,
                                    suggestedMax: 4,
                                    grid: {
                                        color: 'rgba(148, 163, 184, 0.16)',
                                        drawBorder: false
                                    },
                                    ticks: {
                                        precision: 0,
                                        color: '#6c7f9e',
                                        font: {
                                            family: "'Plus Jakarta Sans', sans-serif",
                                            size: 12,
                                            weight: '600'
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
                    confirmButtonColor: '#3085d6',
                    cancelButtonColor: '#d33',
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
