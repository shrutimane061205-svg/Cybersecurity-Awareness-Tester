using System;
using System.Data.SqlClient;

namespace Practice2registration
{
    public partial class Quiz1 : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["username"] == null)
            {
                Response.Redirect("Login.aspx");
            }
        }
        protected void btnSubmit_Click(object sender, EventArgs e)
        {
            if (Session["username"] == null)
            {
                Response.Redirect("Login.aspx");
                return;
            }

            int score = Convert.ToInt32(hfScore.Value);
            string user = Session["username"].ToString();

            string cs = @"Data Source=SHRUTI0625\SHRUTI;Initial Catalog=RegUser;Integrated Security=True";

            using (SqlConnection con = new SqlConnection(cs))
            {
                con.Open();

                SqlCommand cmd1 = new SqlCommand("INSERT INTO QuizResult (Username, Score, TotalQuestions, DateAttempted) " +"VALUES (@u, @s, @t, @d)", con);

                cmd1.Parameters.AddWithValue("@u", user);
                cmd1.Parameters.AddWithValue("@s", score);
                cmd1.Parameters.AddWithValue("@t", 10);
                cmd1.Parameters.AddWithValue("@d", DateTime.Now);

                cmd1.ExecuteNonQuery();


                SqlCommand cmd2 = new SqlCommand( "INSERT INTO Resulttb (Username, Score, TotalQue, DateAttempted) " +"VALUES (@u, @s, @t, @d)", con);
                cmd2.Parameters.AddWithValue("@u", user);
                cmd2.Parameters.AddWithValue("@s", score);
                cmd2.Parameters.AddWithValue("@t", 10);
                cmd2.Parameters.AddWithValue("@d", DateTime.Now);

                cmd2.ExecuteNonQuery();

            }

            Response.Redirect("Result.aspx");
        }
    }
}
