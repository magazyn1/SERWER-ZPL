# SERWER_ZPL

Prosty serwer druku dla drukarki Zebra, uruchamiany na komputerze z Windows jako `server.exe`, który przyjmuje żądania HTTP od klientów i przekazuje dane do drukarki sieciowej Zebra po TCP.

## Cel projektu

Projekt upraszcza drukowanie etykiet w sieci lokalnej: komputery klienckie nie muszą znać bezpośrednio adresu drukarki, tylko korzystają ze stałego adresu serwera `http://serwer-zpl:5000/print`.

## Jak to działa

- `server.exe` działa na komputerze-serwerze i nasłuchuje na `0.0.0.0:5000`.
- Drukarka Zebra jest wskazana w `config.json` przez `zebra_ip` i `zebra_port`, obecnie `192.168.2.109:9100`. Wartości mogą być zmienione poprzez CLI podczas uruchamiania programu.
- Komputery klienckie wysyłają żądanie do `http://localhost:5000/print`.
- Jeśli włączona jest kontrola dostępu, klient musi znajdować się na liście w `allowed_ips.json`.

## INSTRUKCJA

1. WŁACZYĆ DRUKARKĘ ZEBRA
2. UPEWNIĆ SIĘ ŻE DRUKARKA JEST PODŁĄCZONA DO SIECI
3. POBRAĆ I WYPAKOWAĆ SERWER-ZPL.zip
4. OTWORZYĆ PLIK URUCHOM.bat
5. Zezwolić i potwierdzić wszystkie wyskakujące okna
6. Jeżeli ip drukarki zebra lub jej port jest INNY niż domyślny (widoczny po otwarciu URUCHOM.bat) to wprowadzić i kliknąć ENTER

GOTOWE! MOŻNA DRUKOWAĆ

## Konfiguracja (ZAAWANSOWANE)

Konfiguracja znajduje się w pliku `config.json`.

### Kluczowe pola konfiguracji config.json

| Pole | Znaczenie |
|---|---|
| `printer_ip` | Adres endpointu używanego przez klientów: `http://serwer-zpl:5000/print`.|
| `autostart_local_server` | Flaga lokalnego autostartu serwera.|
| `enforce_allowed_ips` | Włącza lub wyłącza whitelistę klientów.|
| `zebra_ip` | Adres IP drukarki Zebra.|
| `zebra_port` | Port TCP drukarki Zebra, domyślnie `9100`.|
| `bind_host` | Interfejs nasłuchu serwera, obecnie `0.0.0.0`.|
| `bind_port` | Port HTTP serwera, obecnie `5000`.|

