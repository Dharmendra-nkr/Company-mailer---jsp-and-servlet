<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="jakarta.tags.functions" prefix="fn" %>
<%@ taglib uri="jakarta.tags.fmt" prefix="fmt" %>

<%
    // Security check: if no one is logged in, redirect to the login page.
    if (session.getAttribute("user") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8" />
  <title>Inbox - TechMail Corp</title>
  <meta name="viewport" content="width=device-width,initial-scale=1" />
  <style>
         :root { /* ... */ }
        body { /* ... */ }
        .topbar { /* ... */ }
        
        .mail-item { 
            display: flex; 
            align-items: center; /* MODIFIED: Align items vertically */
            gap: 15px; 
            padding: 15px 20px; 
            border-bottom: 1px solid var(--border-color); 
            transition: background 0.2s; 
        }
        /* The mail-item is no longer a cursor pointer, as the main area will be a link */
        .mail-item-link {
            flex-grow: 1; /* Allows this part to take up available space */
            display: flex;
            align-items: center;
            gap: 15px;
            text-decoration: none;
            color: inherit;
        }

        /* NEW: Styles for the delete button */
        .delete-btn {
            background: transparent;
            border: none;
            cursor: pointer;
            padding: 8px;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            flex-shrink: 0; /* Prevents the button from shrinking */
        }
        .delete-btn svg {
            width: 20px;
            height: 20px;
            stroke: var(--text-muted);
            transition: stroke 0.2s;
        }
        .delete-btn:hover svg {
            stroke: #ef4444; /* Red color on hover */
        }
        
        /* ... All your other styles ... */
        .avatar { flex-shrink: 0; /* ... */ }
    /* MODIFIED: Changed to a dark theme to match your screenshot */
    :root { 
        --primary-brand: #4CA1AF; 
        --secondary-brand: #2C3E50;
        --bg: #111827; /* Dark background */
        --card: #1F2937; /* Darker card background */
        --text-normal: #F9FAFB; /* Light text */
        --text-muted: #9CA3AF; 
        --border-color: #374151;
    }
    * { box-sizing: border-box; font-family: 'Segoe UI', sans-serif; }
    body { margin: 0; background: var(--bg); color: var(--text-normal); }
    
    .topbar { 
        background: var(--secondary-brand); /* Solid dark top bar */
        color: white; 
        padding: 15px 30px; 
        display: flex; 
        align-items: center; 
        justify-content: space-between;
        border-bottom: 1px solid var(--border-color);
    }
    .topbar-left { display: flex; align-items: center; gap: 20px; }
    .brand { font-size: 22px; font-weight: 700; }
    
    .topbar-right { display: flex; align-items: center; gap: 20px; }
    .user-email { font-size: 14px; color: rgba(255, 255, 255, 0.9); }
    .logout-btn {
        background: rgba(255, 255, 255, 0.1);
        border: 1px solid rgba(255, 255, 255, 0.2);
        color: white; padding: 8px 15px; border-radius: 8px; cursor: pointer;
        font-weight: bold; transition: background 0.2s;
    }
    .logout-btn:hover { background: rgba(255, 255, 255, 0.2); }

    /* MODIFIED: Added padding to the layout to fix the "cut-off" issue */
    .layout { display: flex; max-width: 1400px; margin: 28px auto; gap: 20px; padding: 0 20px; }

    .sidebar { width: 220px; background: var(--card); border-radius: 12px; padding: 16px; border: 1px solid var(--border-color); }
    .compose-btn { 
        display: block; width: 100%; padding: 12px; border-radius: 10px; 
        background: var(--primary-brand); 
        color: white; text-align: center; font-weight: 700; text-decoration: none; margin-bottom: 20px;
        transition: opacity 0.2s;
    }
    .compose-btn:hover { opacity: 0.9; }
    .folder { padding: 12px 10px; border-radius: 8px; color: var(--text-muted); cursor: pointer; font-weight: 500;}
    .folder.active, .folder:hover { background: rgba(76, 161, 175, 0.1); color: var(--primary-brand); }
    .content { flex: 1; }
    .card { background: var(--card); border-radius: 12px; border: 1px solid var(--border-color); }
    .mail-list-header { display: flex; align-items: center; justify-content: space-between; padding: 15px 20px; border-bottom: 1px solid var(--border-color); }
    .mail-item { display: flex; gap: 15px; padding: 15px 20px; border-bottom: 1px solid var(--border-color); cursor: pointer; transition: background 0.2s; }
    .mail-item:hover { background: #2d3748; }
    .avatar { flex-shrink: 0; width: 44px; height: 44px; border-radius: 50%; background: var(--secondary-brand); color: var(--primary-brand); display: flex; align-items: center; justify-content: center; font-weight: 700; text-transform: uppercase; }
    .mail-main { flex: 1; min-width: 0; }
    .meta { display: flex; justify-content: space-between; gap: 12px; }
    .from { font-weight: 700; color: var(--text-normal); }
    .subject { color: #E2E8F0; margin-top: 4px; font-weight: 500; }
    .snippet { color: var(--text-muted); margin-top: 4px; font-size: 14px; white-space: nowrap; overflow: hidden; text-overflow: ellipsis; }
    .time { color: var(--text-muted); font-size: 13px; white-space: nowrap; }

    /* NEW: Styles for the new fixed buttons */
    .fixed-button {
        position: fixed;
        width: 50px;
        height: 50px;
        border-radius: 50%;
        background: var(--primary-brand);
        color: white;
        display: flex;
        align-items: center;
        justify-content: center;
        text-decoration: none;
        font-size: 24px;
        box-shadow: 0 4px 12px rgba(0,0,0,0.2);
        border: none;
        cursor: pointer;
        transition: transform 0.2s;
    }
    .fixed-button:hover { transform: scale(1.1); }
    .back-home-btn { bottom: 20px; left: 20px; }
    .compose-fab-btn { bottom: 20px; right: 20px; }  </style>
</head>
<body>

  <div class="topbar">
    <div class="topbar-left">
        <div class="brand">TechMail Corp</div>
    </div>
    <div class="topbar-right">
<a href="sendmail.jsp" class="fixed-button compose-fab-btn" title="Compose New Mail">
    <svg xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M17 3a2.828 2.828 0 1 1 4 4L7.5 20.5 2 22l1.5-5.5L17 3z"></path></svg>
</a>        <div class="user-email">${sessionScope.user}</div>
        <form action="LogoutServlet" method="post">
            <button type="submit" class="logout-btn">Logout</button>
        </form>
    </div>
  </div>

  <div class="layout">
    <aside class="sidebar">
      <a href="sendmail.jsp" class="compose-btn">Compose</a>
      <div class="folder active">Inbox</div>
      <div class="folder">Sent</div>
      <div class="folder">Drafts</div>
      <div class="folder">Trash</div>
    </aside>
    <section class="content">
            <div class="card">
                <div class="mail-list-header">
                    <%-- ... --%>
                </div>
                <div id="mailList">
                    <c:choose>
                        <c:when test="${empty mails}">
                            <div style="padding: 40px; text-align: center; color: var(--muted)">
                                No messages found in your inbox.
                            </div>
                        </c:when>
                        <c:otherwise>
                            <c:forEach var="m" items="${mails}">
                                <div class="mail-item">
                                    <a href="#" class="mail-item-link"> <%-- This part can link to a "read mail" page later --%>
                                        <div class="avatar">${fn:substring(m.sender, 0, 1)}</div>
                                        <div class="mail-main">
                                            <div class="meta">
                                                <div class="from">${m.sender}</div>
                                                <div class="time"><fmt:formatDate value="${m.sent_time}" pattern="dd MMM"/></div>
                                            </div>
                                            <div class="subject">${m.subject}</div>
                                            <div class="snippet">${m.snippet}</div>
                                        </div>
                                    </a>
                                    <form action="deleteMail" method="post" onsubmit="return confirm('Are you sure you want to delete this mail?');">
                                        <input type="hidden" name="mailId" value="${m.id}">
                                        <button type="submit" class="delete-btn" title="Delete Mail">
                                            <svg xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><polyline points="3 6 5 6 21 6"></polyline><path d="M19 6v14a2 2 0 0 1-2 2H7a2 2 0 0 1-2-2V6m3 0V4a2 2 0 0 1 2-2h4a2 2 0 0 1 2 2v2"></path><line x1="10" y1="11" x2="10" y2="17"></line><line x1="14" y1="11" x2="14" y2="17"></line></svg>
                                        </button>
                                    </form>
                                </div>
                            </c:forEach>
                        </c:otherwise>
                    </c:choose>
                </div>
            </div>
        </section>
    </div>
  
  <a href="home.jsp" class="fixed-button back-home-btn" title="Back to Home">
    <svg xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M3 9l9-7 9 7v11a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2z"></path><polyline points="9 22 9 12 15 12 15 22"></polyline></svg>
  </a>

</body>
</html>