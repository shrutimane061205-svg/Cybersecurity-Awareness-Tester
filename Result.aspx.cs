using System;
using System.Data.SqlClient;

namespace Practice2registration
{
    public partial class Result : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadResult();
            }
        }

        void LoadResult()
        {
            if (Session["username"] == null)
            {
                lblMessage.Text = "Session expired. Please login again.";
                return;
            }

            string user = Session["username"].ToString();

            string cs = @"Data Source=SHRUTI0625\SHRUTI; Initial Catalog=RegUser; Integrated Security=True";

            using (SqlConnection con = new SqlConnection(cs))
            {
                string query = @"SELECT TOP 1 Score, TotalQue FROM Resulttb WHERE Username=@u ORDER BY ResultID DESC";

                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@u", user);

                con.Open();
                SqlDataReader dr = cmd.ExecuteReader();

                if (dr.Read())
                {
                    int score = Convert.ToInt32(dr["Score"]);
                    int total = Convert.ToInt32(dr["TotalQue"]);

                    lblScore.Text = score + " / " + total;

                    if (score == total)
                        lblMessage.Text = "Perfect score! Outstanding work! 🏆";
                    else if (score >= total * 0.7)
                        lblMessage.Text = "Great job! You did really well! 😊";
                    else if (score >= total * 0.4)
                        lblMessage.Text = "Good effort! Keep learning 👍";
                    else
                        lblMessage.Text = "Don’t worry! Practice makes perfect 💪";
                }
                else
                {
                    lblScore.Text = "";
                    lblMessage.Text = "No quiz attempt found.";
                }
            }
        }
    }
}
