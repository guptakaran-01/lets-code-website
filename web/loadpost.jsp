<%@page import="com.tech.blog.entities.User"%>
<%@page import="com.tech.blog.dao.UserDao"%>
<%@page import="com.tech.blog.dao.LikeDao"%>
<%@page import="java.util.List"%>
<%@page import="com.tech.blog.entities.Post"%>
<%@page import="com.tech.helper.ConnectionProvider"%>
<%@page import="com.tech.blog.dao.PostDao"%>


<div class="row">
    <%
        PostDao d = new PostDao(ConnectionProvider.getConnection());

        int cid = Integer.parseInt(request.getParameter("cid"));
        List<Post> posts = null;
        if (cid == 0) {
            posts = d.getAllPosts();
        } else {
            posts = d.getPostByCatId(cid);
        }
        if (posts.size() == 0) {
            out.println("<h5 class='display-3 text-center'>No post in this Category</h5>");
            return;
        }
        for (Post p : posts) {
    %>
    
    <% UserDao dao=new UserDao(ConnectionProvider.getConnection());
                                    User u=dao.getUserByUid(p.getUid());                                        
                                        %>
    <div class="col-md-6 mt-3">
        <div class="card">
            <div class="card-body">
                <img src="post_pic/<%=p.getPpic()%>" class="card-img-top" alt="...">
                <b><%=p.getPtitle()%></b>
                <p><%=p.getPcontent()%></p>

            </div>
            <div class="card-footer  text-center">
                <%  LikeDao ldao = new LikeDao(ConnectionProvider.getConnection());
                %>

                <a href="#!" onclick="doLike(<%= p.getPid()%>, <%= u.getId()%>)" class="btn btn-outline-dark btn-sm"><i class="fa fa-thumbs-o-up"></i> <span class="like-counter"> <%= ldao.countLikeOnPost(p.getPid())%> </span></a>
                <a href="#!" class="btn btn-outline-dark btn-sm"><i class="fa fa-commenting-o"></i> <span>20 </span></a>
                <a href="readMore.jsp?post-id=<%=p.getPid()%>" class="btn btn-outline-dark btn-sm">Read more</a>
            </div>
        </div>

    </div>

    <%

        }


    %>

</div>