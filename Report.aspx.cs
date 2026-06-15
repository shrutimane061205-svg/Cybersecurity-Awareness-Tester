using System;
using System.Data;
using System.Data.SqlClient;

namespace Practice2registration
{
    public partial class Report : System.Web.UI.Page
    {
        string cs = @"Data Source=SHRUTI0625\SHRUTI; Initial Catalog=RegUser; Integrated Security=True";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                if (Session["username"] == null)
                {
                    Response.Redirect("Login.aspx");
                }

                lblUser.Text = Session["username"].ToString();
                LoadReport();
            }
        }

        void LoadReport()
        {
            using (SqlConnection con = new SqlConnection(cs))
            {
                SqlCommand cmd = new SqlCommand(
                    "SELECT Score, TotalQue, DateAttempted FROM Resulttb WHERE Username=@u ORDER BY DateAttempted DESC", con);

                cmd.Parameters.AddWithValue("@u", Session["username"].ToString());

                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                da.Fill(dt);

                if (dt.Rows.Count > 0)
                {
                    gvReport.DataSource = dt;
                    gvReport.DataBind();
                }
                else
                {
                    gvReport.Visible = false;
                    lblNoData.Text = "No quiz attempts found yet.";
                }
            }
        }

       
    }
}
