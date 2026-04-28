# Changelog

## 2026-04-27

### Dodano
- Dokumentację projektu w formie `README.md` z opisem działania serwera, sposobu uruchomienia i konfiguracji.
- Dokumentację zmian w formie `CHANGELOG.md`.
- Opis architektury: `server.exe` na komputerze Windows, endpoint HTTP na porcie `5000` oraz drukarka Zebra po TCP na porcie `9100`.
- Koncepcję korzystania ze stałej nazwy `serwer-zpl` zamiast bezpośredniego odwoływania się do IP serwera przez klientów.
- Założenia do prostego GUI do zmiany ustawień z `config.json`, w tym `zebra_ip` i parametrów serwera.
- Materiały diagnostyczne i poprawiony skrypt debug do obsługi odczytu konfiguracji przez PowerShell zamiast przez BAT parsujący JSON.

### Ustalono
- Domyślny adres dla klientów to `http://serwer-zpl:5000/print`.
- Serwer lokalnie działa pod `http://127.0.0.1:5000/health`.
- Aktualna konfiguracja wskazuje drukarkę Zebra pod `192.168.2.109:9100`.
- Serwer nasłuchuje na `0.0.0.0:5000`.

### Wymagania środowiskowe
- Inne komputery muszą rozpoznawać nazwę `serwer-zpl` przez DNS albo `hosts`.
- Jeśli aktywna jest whitelist IP, klient musi być wpisany do `allowed_ips.json`.
