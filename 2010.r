library (readr)
library (dplyr)

dados_2010 <- read_delim(
    "votacao_candidato_munzona_2010_MG.csv",
    delim = ";",
    locale = locale(encoding = "latin1")
)

governador <- dados_2010 %>%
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