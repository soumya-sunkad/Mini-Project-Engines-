
import unittest
import requests

BASE_URL = "http://127.0.0.1:8000"

class AttendanceAPITests(unittest.TestCase):

    def test_home(self):
        response = requests.get(BASE_URL + "/")
        self.assertEqual(response.status_code, 200)

    def test_health(self):
        response = requests.get(BASE_URL + "/health")
        self.assertEqual(response.status_code, 200)
        self.assertEqual(response.json()["status"], "OK")

    def test_students(self):
        response = requests.get(BASE_URL + "/students")
        self.assertEqual(response.status_code, 200)
        self.assertIsInstance(response.json(), list)

    def test_subjects(self):
        response = requests.get(BASE_URL + "/subjects")
        self.assertEqual(response.status_code, 200)

    def test_faculty(self):
        response = requests.get(BASE_URL + "/faculty")
        self.assertEqual(response.status_code, 200)

    def test_shortage_report(self):
        response = requests.get(BASE_URL + "/report/shortage")
        self.assertEqual(response.status_code, 200)

    def test_audit_log(self):
        response = requests.get(BASE_URL + "/audit")
        self.assertEqual(response.status_code, 200)

if __name__ == "__main__":
    unittest.main(verbosity=2)
