library (readr)
library (dplyr)

dados_2006 <- read_delim(
    "votacao_candidato_munzona_2006_MG.csv",
    delim = ";",
    locale = locale(encoding = "latin1")
)

governador <- dados_2006 %>%
    filter(NM_MUNICIPIO == "MARIPÁ DE MINAS",
    DS_CARGO == "Governador"
    ) %>% select(
        ANO_ELEICAO,
        NM_MUNICIPIO,
        NR_TURNO,
        NM_CANDIDATO,
        SG_PARTIDO,
        QT_VOTOS_NOMINAIS,
        DS_SIT_TOT_TURNO
    )

View(governador)

senador_2006 <- dados_2006 %>%
    filter(NM_MUNICIPIO == "MARIPÁ DE MINAS",
    DS_CARGO == "Senador",
    ) %>% select(
        ANO_ELEICAO,
        NM_CANDIDATO,
        SG_PARTIDO,
        QT_VOTOS_NOMINAIS,
        DS_SIT_TOT_TURNO
    )
View(senador_2006)

deputados_2006 <- dados_2006 %>%
    filter(NM_MUNICIPIO == "MARIPÁ DE MINAS",
    DS_CARGO == "Deputado Federal",
    ) %>% select(
        ANO_ELEICAO,
        NM_CANDIDATO,
        SG_PARTIDO,
        QT_VOTOS_NOMINAIS,
        DS_SIT_TOT_TURNO
    ) %>%
    arrange(desc(QT_VOTOS_NOMINAIS))
View(deputados_2006)

senador_2010 <- dados_2010 %>%
    filter(NM_MUNICIPIO == "MARIPÁ DE MINAS",
    DS_CARGO == "Senador",
    ) %>% select(
        ANO_ELEICAO,
        NM_CANDIDATO,
        SG_PARTIDO,
        QT_VOTOS_NOMINAIS,
        DS_SIT_TOT_TURNO
    ) %>%
    arrange(desc(QT_VOTOS_NOMINAIS))
View(senador_2010)