<%@include file="header.jsp" %>

<div class="row justify-content-center">
    <div class="col-md-6 col-lg-4">
        <div class="card p-4 bg-secondary">
            <div class="card-body">
                <h2 class="card-title text-center mb-4">Create Your Account</h2>
                <form action="RegisterServlet" method="post">
                    <div class="mb-3">
                        <label class="form-label">Username</label>
                        <input type="text" class="form-control" name="username" required>
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Email</label>
                        <input type="email" class="form-control" name="email" required>
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Password</label>
                        <input type="password" class="form-control" name="password" required>
                    </div>
                    <button type="submit" class="btn btn-primary w-100">Create Account</button>
                </form>
                 <div class="text-center mt-3">
                    <p>Already have an account? <a href="login.jsp">Login here</a></p>
                </div>
            </div>
        </div>
    </div>
</div>

<%@include file="footer.jsp" %>