# EE282 Final Project
# Sebastian Gallego
# Run on R (4.6.1)

library(ggplot2)

fam <- c("GH1","GH2","GH5","GH9","GH16","GH31","GH35","CE4","PL1","PL4")
sp  <- c("B.terrestris","O.lignaria","H.rubicundus","C.latitarsis","A.cerasifolii",
         "V.crabro","D.longicaudata","N.vitripennis","B.kinseyi","V.vulgaris")

m <- matrix(c(
  1,1,2,2,1,  3,6,5,8,3,    # GH1
  2,2,2,2,2,  2,2,3,2,2,    # GH2
  0,0,0,0,0,  0,0,0,12,0,   # GH5
  1,1,1,1,0,  1,1,1,1,1,    # GH9
  2,2,5,2,2,  3,1,3,2,2,    # GH16
  3,3,3,3,3,  5,4,5,6,4,    # GH31
  1,1,1,1,1,  1,1,2,1,1,    # GH35
  1,1,1,1,1,  2,1,1,2,2,    # CE4
  0,0,0,0,0,  0,0,0,7,0,    # PL1
  0,0,0,0,0,  0,0,0,7,0     # PL4
), nrow = 10, byrow = TRUE, dimnames = list(fam, sp))

colSums(m)   # check: should be 11 11 15 12 10 17 16 20 48 15


hm <- as.data.frame(as.table(m))
names(hm) <- c("family", "species", "count")

hm$group <- ifelse(hm$species %in% sp[1:5], "bee", "wasp")

type <- c(GH1="Hemicellulolytic", GH2="Pectinolytic", GH5="Cellulolytic",
          GH9="Cellulolytic", GH16="Hemicellulolytic", GH31="Hemicellulolytic",
          GH35="Pectinolytic", CE4="Hemicellulolytic", PL1="Pectinolytic", PL4="Pectinolytic")
hm$type <- factor(type[as.character(hm$family)],
                  levels = c("Cellulolytic", "Hemicellulolytic", "Pectinolytic"))

hm$family  <- factor(hm$family,  levels = rev(fam))
hm$species <- factor(hm$species, levels = sp)


ggplot(hm, aes(x = species, y = family, fill = group, alpha = count)) +
  geom_tile(color = "white", linewidth = 0.6) +
  geom_text(aes(label = count), alpha = 1, size = 3.5, color = "black") +
  scale_fill_manual(values = c(bee = "#6FA8DC", wasp = "#F6B26B"), guide = "none") +
  scale_alpha_continuous(range = c(0.08, 1), guide = "none") +
  facet_grid(type ~ group, scales = "free", space = "free") +
  labs(x = NULL,
       y = "Candidate PCWDEs",
       caption = "Cell values are protein counts per family (CAZyme calls supported by at least 2 dbCAN tools)") +
  theme_minimal() +
  theme(axis.text.x = element_text(angle = 45, hjust = 1),
        panel.grid = element_blank(),
        strip.text.y = element_text(angle = 0, hjust = 0),
        plot.caption = element_text(hjust = 0))

ggsave("pcwde_heatmap.png", width = 7.5, height = 5.2, dpi = 300)
