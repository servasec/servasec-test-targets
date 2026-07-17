package main

import (
	"crypto/md5"
	"crypto/rand"
	"crypto/rsa"
	"crypto/tls"
	"database/sql"
	"fmt"
	"io/ioutil"
	"net/http"
	"os"
	"os/exec"
	"text/template"
)

// G101: Hardcoded credentials
const (
	AwsAccessKeyID     = "AKIAIOSFODNN7EXAMPLE"
	AwsSecretAccessKey = "wJalrXUtnFEMI/K7MDENG/bPxRfiCYEXAMPLEKEY"
)

// G101: Hardcoded credentials (alternate pattern)
var (
	DBPassword = "admin123"
	APIKey     = "sk-proj-abc123def456ghi789"
)

func main() {
	http.HandleFunc("/user", handleUser)
	http.HandleFunc("/exec", handleExec)
	http.HandleFunc("/redirect", handleRedirect)
	http.ListenAndServe(":8080", nil)
}

// G107: URL provided to HTTP request as taint input
func handleRedirect(w http.ResponseWriter, r *http.Request) {
	url := r.URL.Query().Get("url")
	resp, _ := http.Get(url)
	defer resp.Body.Close()
}

// G204: Command execution with taint input
func handleExec(w http.ResponseWriter, r *http.Request) {
	cmd := r.URL.Query().Get("cmd")
	out, _ := exec.Command("sh", "-c", cmd).Output()
	w.Write(out)
}

// G301/G302: File permissions too broad
func createUserDir() {
	os.MkdirAll("/tmp/users", 0777)
	ioutil.WriteFile("/tmp/users/file.txt", []byte("data"), 0777)
}

// G304: File path provided as taint input
func readFile(path string) {
	data, _ := ioutil.ReadFile(path)
	fmt.Println(string(data))
}

// G306: Write file with too broad permissions
func writeFile(path string, data []byte) {
	ioutil.WriteFile(path, data, 0666)
}

// G401: Use of weak crypto (MD5)
func hashPassword(password string) string {
	h := md5.New()
	h.Write([]byte(password))
	return fmt.Sprintf("%x", h.Sum(nil))
}

// G402: TLS InsecureSkipVerify
func insecureHTTPClient() *http.Client {
	return &http.Client{
		Transport: &http.Transport{
			TLSClientConfig: &tls.Config{
				InsecureSkipVerify: true,
			},
		},
	}
}

// G501: Import blacklist (crypto/md5 already imported above)

// G107: URL from environment variable
func fetchFromEnv() {
	url := os.Getenv("EXTERNAL_URL")
	http.Get(url)
}

// SQL Injection
func handleUser(w http.ResponseWriter, r *http.Request) {
	name := r.URL.Query().Get("name")
	db, _ := sql.Open("sqlite3", ":memory:")
	// G204: SQL injection
	query := fmt.Sprintf("SELECT * FROM users WHERE name = '%s'", name)
	db.Query(query)
}

// Template injection
func handleTemplate(data string) {
	t, _ := template.New("test").Parse(data)
	t.Execute(os.Stdout, nil)
}

// Weak random for security
func generateToken() string {
	b := make([]byte, 32)
	rand.Read(b)
	return fmt.Sprintf("%x", b)
}

// G110: Potential DoS via decompression bomb
func decompress(r *http.Request) {
	http.MaxBytesReader(w, r.Body, 1<<60)
}
