# Analyse et visualisation des données
# Projet de session POL-6078 - Ève Chabot-Veilleux
# Même code que dans projet.Rmd, regroupé dans un script.
# À exécuter avec le dossier projet_session comme répertoire de travail.

library(dplyr)    # pour manipuler les données
library(ggplot2)  # pour les graphiques

# Lire le fichier (Excel en français sépare les colonnes par des points-virgules)
mentions <- read.csv2("data/mentions.csv", fileEncoding = "latin1")
head(mentions, 10)

# Part de chaque cadrage, par parti
par_cadrage <- mentions %>%
  group_by(parti, cadrage) %>%      # un groupe par parti et par cadrage
  summarise(n = sum(n)) %>%         # additionner les mentions des 4 mots
  group_by(parti) %>%               # regrouper par parti seulement
  mutate(part = n / sum(n))         # part de chaque cadrage dans le parti

par_cadrage

ggplot(par_cadrage, aes(x = parti, y = part, fill = cadrage)) +
  geom_col() +                                    # barres empilées
  scale_y_continuous(labels = scales::percent) +  # axe en pourcentages
  labs(title = "Cadrage du conflit israélo-palestinien selon le parti",
       subtitle = "Chambre des communes, oct. 2023 à mars 2025",
       x = "Parti", y = "Part des mentions du parti", fill = "Cadrage") +
  theme_minimal()

ggsave("images/cadrage_par_parti.png", width = 8, height = 5)

# Détail par mot
par_mot <- mentions %>%
  group_by(parti) %>%
  mutate(part = n / sum(n))         # part de chaque mot dans le parti

ggplot(par_mot, aes(x = part, y = mots, fill = cadrage)) +
  geom_col() +
  facet_wrap(~ parti, nrow = 1) +                 # un petit graphique par parti
  scale_x_continuous(labels = scales::percent) +
  labs(title = "Mots employés par chaque parti",
       x = "Part des mentions du parti", y = NULL, fill = "Cadrage") +
  theme_minimal()

ggsave("images/mots_par_parti.png", width = 9, height = 6)
