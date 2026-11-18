using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;

namespace woodvista
{
    public static class DbHelper
    {
        public static string GetConnectionString()
        {
            string primaryDb = @"C:\Users\Dhruvi\source\repos\WebApp\App_Data\woodvista.mdf";
            if (System.IO.File.Exists(primaryDb))
            {
                return $@"Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename={primaryDb};Integrated Security=True;Connect Timeout=30";
            }

            var cs = ConfigurationManager.ConnectionStrings["WoodVistaDB"];
            if (cs != null && !string.IsNullOrEmpty(cs.ConnectionString)) return cs.ConnectionString;
            return @"Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=|DataDirectory|\woodvista.mdf;Integrated Security=True;Connect Timeout=30";
        }

        public static SqlConnection GetConnection()
        {
            var conn = new SqlConnection(GetConnectionString());
            if (conn.State != ConnectionState.Open) conn.Open();
            return conn;
        }

        public static DataTable ExecuteQuery(string query, SqlParameter[] parameters = null)
        {
            var dt = new DataTable();
            using (var conn = GetConnection())
            using (var cmd = new SqlCommand(query, conn))
            {
                if (parameters != null) cmd.Parameters.AddRange(parameters);
                using (var da = new SqlDataAdapter(cmd))
                {
                    da.Fill(dt);
                }
            }
            return dt;
        }

        public static int ExecuteNonQuery(string query, SqlParameter[] parameters = null)
        {
            using (var conn = GetConnection())
            using (var cmd = new SqlCommand(query, conn))
            {
                if (parameters != null) cmd.Parameters.AddRange(parameters);
                return cmd.ExecuteNonQuery();
            }
        }

        public static object ExecuteScalar(string query, SqlParameter[] parameters = null)
        {
            using (var conn = GetConnection())
            using (var cmd = new SqlCommand(query, conn))
            {
                if (parameters != null) cmd.Parameters.AddRange(parameters);
                return cmd.ExecuteScalar();
            }
        }

        public static SqlParameter Param(string name, object value)
        {
            return new SqlParameter(name, value ?? DBNull.Value);
        }
    }
}
