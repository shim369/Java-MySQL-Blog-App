package dao;

/** Database connection settings, read from environment variables with local defaults. */
final class DbConfig {
	static final String JDBC_URL = env("DB_URL",
			"jdbc:mysql://localhost/javablog?characterEncoding=UTF-8&serverTimezone=Asia/Tokyo");
	static final String DB_USER = env("DB_USER", "root");
	static final String DB_PASS = env("DB_PASS", "");

	private DbConfig() {
	}

	private static String env(String name, String defaultValue) {
		String value = System.getenv(name);
		return value != null ? value : defaultValue;
	}
}
