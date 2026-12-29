-- 1. Tabela administratorów
DROP TABLE IF EXISTS news CASCADE;
DROP TABLE IF EXISTS administrators CASCADE;

CREATE TABLE administrators (
  id              SERIAL PRIMARY KEY,
  username        VARCHAR(50) NOT NULL UNIQUE,
  email           VARCHAR(255) NOT NULL UNIQUE,
  password_hash   VARCHAR(255) NOT NULL
);

-- 2. Tabela wiadomości
CREATE TABLE news (
  id              SERIAL PRIMARY KEY,
  title           VARCHAR(200) NOT NULL,
  content         TEXT NOT NULL,
  author_id       INTEGER NOT NULL REFERENCES administrators(id) ON DELETE RESTRICT,
  is_published    BOOLEAN NOT NULL DEFAULT FALSE,
  published_at    TIMESTAMPTZ
);

-- 3. Dodaj przykładowego admina
-- Hasło: admin123 (bcrypt hash)
INSERT INTO administrators (username, email, password_hash)
VALUES ('administrator', 'admin@example.com', '013c6889f799cd986a735118e1888727d1435f7f623d05d58c61bf2cd8b49ac90105e5786ceaabd62bbc27336153d0d316b2d13b36804080c44aa6198c533215');

-- 4. Dodaj aktualności
INSERT INTO news (title, content, author_id, is_published, published_at)
VALUES 
(
    'Działanie 3.4 Zrównoważona gospodarka wodno-ściekowa',
    '
    <h2><strong>Działanie 3.4 Zrównoważona gospodarka wodno-ściekowa</strong></h2>

    <p>
        Nabór umożliwia współfinansowanie projektów w zakresie wspierania dostępu do wody
        oraz zrównoważonej gospodarki wodnej.
    </p>

    <p><strong>Typy projektu:</strong></p>

    <ol>
        <li>
            Projekty z zakresu gospodarki ściekowej w aglomeracjach od co najmniej 2 tys.
            do poniżej 15 tys. RLM ujętych w KPOŚK, które nie spełniają wymogów Dyrektywy
            Rady z dnia 21 maja 1991 r. dotyczącej oczyszczania ścieków komunalnych.
        </li>

        <li>
            Projekty z zakresu budowy infrastruktury do ujmowania, uzdatniania i dystrybucji
            wody, realizowane w ograniczonym zakresie jako element kompleksowych projektów
            regulujących gospodarkę ściekową (w ramach KPOŚK) lub jako samodzielne projekty
            na obszarach, dla których zapewniony jest odpowiedni sposób zagospodarowania
            ścieków zgodny z Dyrektywą Rady z dnia 21 maja 1991 r., dotyczącą oczyszczania
            ścieków komunalnych.
        </li>

        <li>
            Projekty z zakresu modernizacji, naprawy infrastruktury do ujmowania,
            uzdatniania i dystrybucji wody, ograniczające straty w dostawach wody do
            spożycia, zmniejszające ryzyko wystąpienia awarii oraz zwiększające efektywność
            wykorzystania wody w gminach o liczbie ludności nie większej niż 15 tys.
            mieszkańców.
        </li>
    </ol>

    <p>
        <strong>Data ogłoszenia naboru:</strong> 22.10.2026 r.
    </p>

    <p>
        <strong>Maksymalna wartość dofinansowania:</strong> 85%
    </p>

    <p>
        <strong>Data zakończenia naboru:</strong> 03.12.2026 r.
    </p>

    <p>Zapraszamy do współpracy.</p>
    ',
    1,
    TRUE,
    NOW()
),
(
  'Weryfikacji infrastruktury pod względem wpływu na klimat w latach 2021–2027',
  '
      Zapraszamy Wnioskodawców / Beneficjentów funduszy europejskich do współpracy w zakresie opracowania analizy odporności infrastruktury na zmiany klimatu.

    <p>
      Projekty infrastrukturalne w perspektywie 2021–2027 podlegają obowiązkowi weryfikacji pod względem wpływu na klimat zgodnie z metodologią wynikającą z Zawiadomienia Komisji Europejskiej z 16.09.2021 r. pn. „Wytyczne techniczne dotyczące weryfikacji infrastruktury pod względem wpływu na klimat w latach 2021–2027 (2021/C 373/01)”.
    </p>

    <p>
      W ramach naborów do działań programu Fundusze Europejskie dla Lubelskiego 2021–2027 wnioskodawcy zobowiązani są do przedłożenia oświadczenia o przeprowadzonej weryfikacji projektu oraz opisania wniosków wynikających z analizy wpływu na klimat w sekcji I wniosku o dofinansowanie. Instytucja organizująca nabór ma prawo poprosić o przedstawienie dokumentacji dotyczącej weryfikacji projektu pod względem wpływu na klimat i uzyskania dodatkowych informacji na temat dokumentów.
    </p>

    <p>
      Powyższy wymóg zobligował wnioskodawców do wykonania analizy odporności infrastruktury na zmiany klimatu dla projektów współfinansowanych ze środków zewnętrznych. Analiza powinna być wykonana przed przystąpieniem do realizacji projektu — na etapie prac przygotowawczych.
    </p>

    <p>Weryfikacja pod względem wpływu na klimat projektu dokonywana jest w ramach dwóch filarów:</p>

    <ol>
      <li><strong>Neutralność klimatyczna</strong> – łagodzenie zmian klimatu;</li>
      <li><strong>Odporność na zmianę klimatu</strong> – przystosowanie się do zmiany klimatu.</li>
    </ol>

    <p>
      Każdy z filarów obejmuje etap preselekcji, a następnie (w uzależnieniu od wyników preselekcji) etap szczegółowej analizy.
    </p>

    <p>
      Koszt przeprowadzenia analizy uzależniony jest od zakresu inwestycji, powiązanej z potrzebą obliczenia śladu węglowego.
    </p>

    <p>Zapraszamy do kontaktu i zapoznania się ze szczegółową ofertą.</p>',
  1, TRUE, NOW()
);