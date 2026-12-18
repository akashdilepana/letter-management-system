<%@ page pageEncoding="UTF-8" %>
<header class="frost-topbar">
    <div class="frost-topbar-left">
        <button type="button" class="frost-icon-btn frost-mobile-toggle" id="frostMobileToggle" aria-label="Toggle navigation">
            <i class="feather icon-menu"></i>
        </button>

        <div class="frost-search-pill">
            <i class="feather icon-search frost-search-icon"></i>
            <input type="text" id="frostTopSearch" class="frost-search-input" placeholder="Search letters, subjects, users, designations..." autocomplete="off">
        </div>
    </div>

    <div class="frost-topbar-right">
        <div class="frost-system-pill d-none d-xl-inline-flex">
            <span class="frost-system-dot"></span>
            <span>IS &amp; NM &middot; RDA LMS</span>
        </div>

        <a href="<%=request.getContextPath()%>/index" class="frost-icon-btn" data-toggle="tooltip" data-placement="bottom" title="Dashboard" aria-label="Dashboard">
            <i class="feather icon-home"></i>
        </a>

        <a href="javascript:void(0)" onclick="javascript:toggleFullScreen()" class="frost-icon-btn" data-toggle="tooltip" data-placement="bottom" title="Toggle Fullscreen" aria-label="Toggle Fullscreen">
            <i class="feather icon-maximize full-screen"></i>
        </a>

        <a href="<%=request.getContextPath()%>/letters" class="btn btn-primary frost-topbar-cta">
            <i class="feather icon-plus"></i>
            <span>Add Letter</span>
        </a>

        <div class="dropdown frost-user-dropdown">
            <button type="button" class="frost-user-pill dropdown-toggle" data-toggle="dropdown" aria-haspopup="true" aria-expanded="false">
                <img src="files/images/user.png" alt="My Photo" class="frost-user-pill-avatar">
                <span class="frost-user-pill-name d-none d-md-inline"><%=session.getAttribute("username") != null ? session.getAttribute("username") : "User"%></span>
                <i class="feather icon-chevron-down frost-user-pill-caret"></i>
            </button>
            <ul class="dropdown-menu dropdown-menu-right frost-dropdown-menu">
                <li>
                    <a class="frost-dropdown-item" href="#">
                        <i class="feather icon-settings"></i>
                        <span>Settings</span>
                    </a>
                </li>
                <li>
                    <a class="frost-dropdown-item" href="#">
                        <i class="feather icon-user"></i>
                        <span>Profile</span>
                    </a>
                </li>
                <li class="frost-dropdown-divider"></li>
                <li>
                    <a class="frost-dropdown-item frost-dropdown-danger" href="logout">
                        <i class="feather icon-log-out"></i>
                        <span>Logout</span>
                    </a>
                </li>
            </ul>
        </div>
    </div>
</header>
