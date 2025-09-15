    package iuh.fit.tongquockhanh_tuan4.util;

    import javax.naming.InitialContext;
    import javax.naming.NamingException;
    import javax.sql.DataSource;
    import java.sql.Connection;
    import java.sql.SQLException;

    public class DBUtil {
        private static DataSource dataSource;

        static {
            try {
                InitialContext ctx = new InitialContext();
                dataSource = (DataSource) ctx.lookup("java:comp/env/jdbc/bookstoredb");
            } catch (NamingException e) {
                throw new RuntimeException(e);
            }
        }

        public static Connection getConnection() throws SQLException {
            return dataSource.getConnection();
        }
    }
