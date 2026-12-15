"""Read-only Neon connection check. Never prints credentials. Does not apply SQL."""
import os
import sys
from urllib.parse import urlsplit, parse_qs


def main():
    url = os.environ.get('DATABASE_URL', '')
    if not url:
        print('DATABASE_URL belum diatur pada environment server.')
        return 2
    try:
        parsed = urlsplit(url)
        sslmode = parse_qs(parsed.query).get('sslmode', [''])[0]
        if parsed.scheme not in ('postgresql', 'postgres') or sslmode not in ('require', 'verify-ca', 'verify-full'):
            print('Gunakan connection string PostgreSQL dengan sslmode=require atau verifikasi TLS lebih ketat.')
            return 2
        import psycopg
        with psycopg.connect(url, connect_timeout=10) as conn:
            with conn.cursor() as cur:
                cur.execute('SELECT 1')
                assert cur.fetchone()[0] == 1
        print('Koneksi PostgreSQL melalui TLS berhasil. Tidak ada data yang diubah.')
        return 0
    except Exception as exc:
        # Exception messages may contain hostnames or credentials: do not log them.
        print('Koneksi gagal. Jenis kesalahan:', type(exc).__name__)
        return 1


if __name__ == '__main__':
    sys.exit(main())
