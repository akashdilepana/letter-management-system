<%@ page pageEncoding="UTF-8" %>
<div class="frost-sidebar-backdrop" id="frostSidebarBackdrop"></div>
<nav class="pcoded-navbar frost-sidebar" id="frostSidebar" aria-label="Primary Navigation">
    <div class="frost-sidebar-brand">
        <a href="<%=request.getContextPath()%>/index" class="frost-brand-link">
            <img src="files/images/logo.png" alt="RDA - Letter Management System" class="frost-brand-logo">
            <span class="frost-brand-subtitle">Letter Management</span>
        </a>
        <button type="button" class="frost-sidebar-close" id="frostSidebarClose" aria-label="Close navigation">
            <i class="feather icon-x"></i>
        </button>
    </div>

    <div class="frost-sidebar-scroll">
        <ul class="pcoded-item frost-nav-list" id="navpages">
        </ul>
    </div>

    <div class="frost-sidebar-footer">
        <div class="frost-sidebar-info-card">
            <div class="frost-info-badge">
                <i class="feather icon-shield"></i>
            </div>
            <div class="frost-info-title">IS &amp; NM Division</div>
            <div class="frost-info-desc">Road Development Authority official letter tracking portal.</div>
        </div>

        <div class="frost-sidebar-user">
            <img src="files/images/user.png" alt="User avatar" class="frost-sidebar-avatar">
            <div class="frost-sidebar-user-meta">
                <div class="frost-sidebar-username"><%=session.getAttribute("username") != null ? session.getAttribute("username") : "User"%></div>
                <div class="frost-sidebar-userrole">Active Session</div>
            </div>
            <a href="logout" class="frost-sidebar-logout" data-toggle="tooltip" data-placement="top" title="Logout" aria-label="Logout">
                <i class="feather icon-log-out"></i>
            </a>
        </div>
    </div>
</nav>
