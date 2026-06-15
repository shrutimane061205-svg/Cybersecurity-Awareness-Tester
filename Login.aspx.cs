using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;

namespace Practice2registration
{
    public partial class Login : System.Web.UI.Page
    {
        SqlConnection con = new SqlConnection( @"Data Source=SHRUTI0625\SHRUTI;Initial Catalog=RegUser;Integrated Security=True");

        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            Session ["username"] = txtUsername.Text;
            string password = txtPassword.Text;

            string query = "SELECT COUNT(*) FROM Users WHERE Username=@u AND Password=@p";

            SqlCommand cmd = new SqlCommand(query, con);
            cmd.Parameters.AddWithValue("@u", txtUsername.Text);
            cmd.Parameters.AddWithValue("@p", txtPassword.Text);

            con.Open();
            int count = Convert.ToInt32(cmd.ExecuteScalar());

            if (count == 1)
            {
                Session["username"] = txtUsername.Text;
                string script = "alert('✅ Login Successful!'); window.location='Quiz_or_learn.aspx';";
                ClientScript.RegisterStartupScript(this.GetType(), "Success", script, true);
            }
            else
            {
                lblMessage.Text = "Invalid username or password";
            }
        }
    }
}














