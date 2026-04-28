# SERWER_ZPL

Prosty serwer druku dla drukarki Zebra, uruchamiany na komputerze z Windows jako `server.exe`, który przyjmuje żądania HTTP od klientów i przekazuje dane do drukarki sieciowej Zebra po TCP.

## Cel projektu

Projekt upraszcza drukowanie etykiet w sieci lokalnej: komputery klienckie nie muszą znać bezpośrednio adresu drukarki, tylko korzystają ze stałego adresu serwera `http://serwer-zpl:5000/print`.

## Jak to działa

- `server.exe` działa na komputerze-serwerze i nasłuchuje na `0.0.0.0:5000`.
- Drukarka Zebra jest wskazana w `config.json` przez `zebra_ip` i `zebra_port`, obecnie `192.168.2.109:9100`.
- Komputery klienckie wysyłają żądanie do `http://serwer-zpl:5000/print`.
- Jeśli włączona jest kontrola dostępu, klient musi znajdować się na liście w `allowed_ips.json`.

## Uruchomienie

1. Skopiuj cały folder projektu na komputer, który ma działać jako serwer druku.
2. Uruchom `START_SERWER.bat`.
3. Sprawdź lokalnie działanie serwera pod adresem `http://127.0.0.1:5000/health`.

## Konfiguracja

Konfiguracja znajduje się w pliku `config.json`.

### Kluczowe pola

| Pole | Znaczenie |
|---|---|
| `printer_ip` | Adres endpointu używanego przez klientów: `http://serwer-zpl:5000/print`.|
| `autostart_local_server` | Flaga lokalnego autostartu serwera.|
| `enforce_allowed_ips` | Włącza lub wyłącza whitelistę klientów.|
| `zebra_ip` | Adres IP drukarki Zebra.|
| `zebra_port` | Port TCP drukarki Zebra, domyślnie `9100`.|
| `bind_host` | Interfejs nasłuchu serwera, obecnie `0.0.0.0`.|
| `bind_port` | Port HTTP serwera, obecnie `5000`.|

## Dostęp z innych komputerów

Aby inne komputery mogły drukować, nazwa `serwer-zpl` musi wskazywać na komputer z `server.exe`; najlepiej zrobić to w lokalnym DNS lub routerze, a jeśli to niemożliwe, przez wpis w pliku `hosts`.

Przykład mapowania z dokumentacji:

```txt
192.168.2.107 serwer-zpl
```

To pozwala klientom używać stałego adresu `http://serwer-zpl:5000/print` i `http://serwer-zpl:5000/health`.

## Pliki projektu

| Plik | Opis |
|---|---|
| `server.exe` | Główny serwer drukowania.|
| `START_SERWER.bat` | Prosty skrypt uruchamiający serwer.|
| `config.json` | Ustawienia serwera i drukarki Zebra.|
| `allowed_ips.json` | Lista dozwolonych adresów IP klientów.|
| `logs` | Logi działania serwera.|

## Uwagi operacyjne

Najstabilniejsze działanie daje stały adres IP dla komputera-serwera oraz drukarki Zebra, a także używanie stałej nazwy `serwer-zpl` po stronie klientów.
